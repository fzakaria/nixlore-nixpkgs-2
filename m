From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shod: init at 2.4.0
Date: Sun, 26 Jun 2022 03:59:14 +0000
Message-ID: <178810.rc906751731@nixpkgs.nixlore.dev>
In-Reply-To: <178810.patch.feef954b41dc@nixpkgs.nixlore.dev>
References: <178810@nixpkgs.nixlore.dev> <178810.patch.feef954b41dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178810#discussion_r906751731
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/shod/default.nix b/pkgs/applications/window-managers/shod/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +    let
> +      configFile =
> +        if lib.isDerivation conf || builtins.isPath conf
> +        then conf else writeText "config.h" conf;
> +    in
> +    lib.optionalString (conf != null) "mv ${configFile} config.h";
> +
> +  makeFlags = [ "PREFIX=\${out}" ];

```suggestion
  makeFlags = [ "PREFIX=${placeholder "out"}" ];
```
