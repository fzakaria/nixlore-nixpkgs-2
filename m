From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] preload: init at 0.6.4
Date: Mon, 30 Oct 2023 13:51:09 +0000
Message-ID: <260902.rc1376257883@nixpkgs.nixlore.dev>
In-Reply-To: <260902.patch.a0f5d5e500b4@nixpkgs.nixlore.dev>
References: <260902@nixpkgs.nixlore.dev> <260902.patch.a0f5d5e500b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260902#discussion_r1376257883
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/preload.nix b/nixos/modules/services/misc/preload.nix
> @@ -0,0 +1,32 @@
> [...]
> +        EnvironmentFile = "${preload}/etc/conf.d/preload";
> +        ExecStart = "${getExe preload} --foreground $PRELOAD_OPTS";
> +        Type = "simple";
> +        IOSchedulingClass = 3;
> +        StateDirectory = "preload";
> +        StateDirectoryMode = "0750";
> +        LogsDirectory = "preload";
> +        LogsDirectoryMode = "0750";

Does this service require being run as `root`? Else, I recommend setting `DynamicUser=true`, and giving it whatever it needs in `CapabilityBoundingSet`.

In any case, I think these directories probably don't need read permissions for the `root` group.

```suggestion
        StateDirectory = "preload";
        StateDirectoryMode = "0700";
        LogsDirectory = "preload";
        LogsDirectoryMode = "0700";
```
