From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginxModules: add option disableIPC
Date: Tue, 08 Mar 2022 11:31:19 +0000
Message-ID: <163208.rc821576127@nixpkgs.nixlore.dev>
In-Reply-To: <163208.patch.b672e4dd2c04@nixpkgs.nixlore.dev>
References: <163208@nixpkgs.nixlore.dev> <163208.patch.b672e4dd2c04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163208#discussion_r821576127
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -924,7 +924,7 @@ in
>          PrivateMounts = true;
>          # System Call Filtering
>          SystemCallArchitectures = "native";
> -        SystemCallFilter = [ "~@cpu-emulation @debug @keyring @mount @obsolete @privileged @setuid" ] ++ optionals (cfg.package != pkgs.tengine) [ "~@ipc" ];
> +        SystemCallFilter = [ "~@cpu-emulation @debug @keyring @mount @obsolete @privileged @setuid" ] ++ optionals ((cfg.package != pkgs.tengine) && (!builtins.any (mod: (mod.disableIPC or false)) cfg.package.modules)) [ "~@ipc" ];

```suggestion
        SystemCallFilter = [ "~@cpu-emulation @debug @keyring @mount @obsolete @privileged @setuid" ]
          ++ optionals ((cfg.package != pkgs.tengine) && (!lib.any (mod: (mod.disableIPC or false)) cfg.package.modules)) [ "~@ipc" ];
```
that is a bit better to read.
