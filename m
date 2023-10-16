From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/tachidesk-server: init at 0.7.0
Date: Mon, 16 Oct 2023 13:44:27 +0000
Message-ID: <257733.rc1360690160@nixpkgs.nixlore.dev>
In-Reply-To: <257733.patch.2920ae5b5baf@nixpkgs.nixlore.dev>
References: <257733@nixpkgs.nixlore.dev> <257733.patch.2920ae5b5baf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257733#discussion_r1360690160
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/tachidesk-server.nix b/nixos/modules/services/web-apps/tachidesk-server.nix
> @@ -0,0 +1,200 @@
> [...]
> +            server.basicAuthPassword = "${cfg.config.basicAuth.password}"
> +          ''
> +
> +          (strings.concatMapStrings (s: s + "\n") ((
> +            concatLists (mapAttrsToList (name: value:
> +              optional (value != null) ''${name} = ${mapAttrToString value}''
> +            ) cfg.extraConfig)
> +          )))

Maybe this would be a good place to use `lib.pipe` for ease of reading?

```suggestion
          (pipe cfg.extraConfig [
            (builtins.filterAttrs (_: x: x != null))
            (mapAttrsToList (name: value: ''${name} = ${mapAttrToString value}''))
            concatLines
          ])
```
