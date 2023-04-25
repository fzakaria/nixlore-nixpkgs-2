From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lldap: init at 0.4.3; nixos/lldap: init; nixosTests.lldap: init
Date: Tue, 25 Apr 2023 19:53:15 +0000
Message-ID: <227916.rc1176971904@nixpkgs.nixlore.dev>
In-Reply-To: <227916.rc1176914600@nixpkgs.nixlore.dev>
References: <227916@nixpkgs.nixlore.dev> <227916.rc1176914600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227916#discussion_r1176971904
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/lldap.nix b/nixos/modules/services/databases/lldap.nix
> @@ -0,0 +1,121 @@
> [...]
> +      wantedBy = [ "multi-user.target" ];
> +      serviceConfig = {
> +        ExecStart = "${lib.getExe cfg.package} run --config-file ${format.generate "lldap_config.toml" cfg.settings}";
> +        StateDirectory = "lldap";
> +        WorkingDirectory = "%S/lldap";
> +        User = "lldap";
> +        Group = "lldap";
> +        DynamicUser = true;

The working directory is set to `/var/lib/lldap` via `WorkingDirectory = "%S/lldap";`.
The sqlite is relative to the working directory due to the relative path in `"sqlite://./users.db?mode=rwc"`.

You can validate this yourself using the following [`nixos-shell`](https://github.com/Mic92/nixos-shell)

```nix
{ ... }:

{
  services.lldap.enable = true;
  services.openssh.enable = true;

  virtualisation = {
    forwardPorts = [
      { from = "host"; host.port = 2222; guest.port = 22; }
    ];
  };
  nixos-shell.mounts = {
    mountHome = false;
    mountNixProfile = false;
  };
}
```

```
❯ nix-shell -p nixos-shell --command "nixos-shell -I nixpkgs=. vm.nix"
```
to start the `nixos-shell` and then executing within it:
```
[root@nixos:~]# ls -lash /var/lib/lldap/
total 64K
4.0K drwxr-xr-x 2 lldap lldap 4.0K Apr 25 19:45 .
4.0K drwx------ 3 root  root  4.0K Apr 25 19:45 ..
4.0K -r-------- 1 lldap lldap  128 Apr 25 19:45 server_key
 52K -rw-r--r-- 1 lldap lldap  48K Apr 25 19:45 users.db
```
