From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/pounce: init module
Date: Sat, 12 Mar 2022 16:30:48 +0000
Message-ID: <163862.rc825322179@nixpkgs.nixlore.dev>
In-Reply-To: <163862.patch.73f40c4a81fe@nixpkgs.nixlore.dev>
References: <163862@nixpkgs.nixlore.dev> <163862.patch.73f40c4a81fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163862#discussion_r825322179
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/pounce.nix b/nixos/modules/services/networking/pounce.nix
> @@ -0,0 +1,224 @@
> [...]
> +        ExecStart = "${pkgs.pounce}/bin/pounce ${configFile}";
> +        Restart = "always";
> +        RuntimeDirectory = "pounce";
> +        RuntimeDirectoryMode = "0700";
> +      };
> +    };
> +
> +    users.users = optionalAttrs (cfg.user == defaultUser) {

```suggestion
    users.users = mkIf (cfg.user == defaultUser) {
```
`optionalAttrs` can get you into trouble with infinite recursion in modules. it's good practice to use `mkIf` instead of the `optional*` family of functions to produce config values unless the default value of `{}` is important.
