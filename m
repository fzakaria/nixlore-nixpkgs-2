From: "maxgitt" <maxgitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] the permissions for the datadog-agent need to be modifiable
Date: Tue, 30 Jun 2020 20:46:08 +0000
Message-ID: <91649.rc447968249@nixpkgs.nixlore.dev>
In-Reply-To: <91649.rc446668952@nixpkgs.nixlore.dev>
References: <91649@nixpkgs.nixlore.dev> <91649.rc446668952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91649#discussion_r447968249
X-GitHub-Login: maxgitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/datadog-agent.nix b/nixos/modules/services/monitoring/datadog-agent.nix
> @@ -201,6 +201,16 @@ in {
>            excluded_interfaces = [ "lo" "lo0" ]; } ];
>        };
>      };
> +
> +    permissions = mkOption {

Hey @Ma27 I did some digging. Here is what I have:

The datadog-agent's User/Group is `datadog` by default from the datadog module. The agent attempts to call into `run/user/1000/gvfs` or the Gnome Virtual File System. Take a look.
```
[myorg@myhost:/run/user]$ ll
total 0
drwx------ 5 myorg myorg 100 Jun 30 07:41 1000

[myorg@myhost:/run/user/1000]$ ll
total 0
drwx------ 3 myorg myorg 60 Jun 30 07:41 dbus-1
dr-x------ 2 myorg myorg  0 Jun 30 07:41 gvfs
drwxr-xr-x 2 myorg myorg 80 Jun 30 19:41 systemd
```

Of course it makes sense that the agent doesn't have access to `gvfs`. I also found similar issues [here](https://github.com/DataDog/datadog-agent/issues/5082) and [here](https://github.com/DataDog/dd-agent/issues/2932) where the fix is to either set root permissions or blacklist the offending error. So naturally I tried

```
[myorg@myhost:~]$ cat /etc/datadog-agent/conf.d/disk.d/conf.yaml | jq
{
  "init_config": null,
  "instances": [
    {
      "device_blacklist": [
        "gvfs"
      ],
      "file_system_blacklist": [
        "gvfs"
      ],
      "mount_point_blacklist": [
        "gvfs"
      ],
      "use_mount": false
    }
  ]
}

```

And, yet even after attempting to blacklist the gvfs I'm still left with the same error as before:
```
Jun 30 20:41:37 myhost somehash-unit-script-datadog-agent-start[32208]: 2020-06-30 20:41:37 UTC | CORE | WARN | (pkg/collector/py/datadog_agent.go:148 in LogMessage) | (disk.py:107) | Unable to get disk metrics for /run/user/1000/gvfs: [Errno 13] Permission denied: '/run/user/1000/gvfs'
```

I would agree that datadog shouldn't be run as root but the only solution that has worked for me thus far is modifying upstream to run datadog via root.
