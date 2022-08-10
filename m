From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] diffsitter: init at 0.7.1
Date: Wed, 10 Aug 2022 13:57:30 +0000
Message-ID: <130835.rc942485910@nixpkgs.nixlore.dev>
In-Reply-To: <130835.rc941145905@nixpkgs.nixlore.dev>
References: <130835@nixpkgs.nixlore.dev> <130835.rc941145905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130835#discussion_r942485910
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/diffsitter/default.nix b/pkgs/tools/text/diffsitter/default.nix
> @@ -0,0 +1,78 @@
> [...]
> +              (lib.strings.removeSuffix "-grammar" name)
> +              + ".so";
> +            path = "${drv}/parser";
> +          }
> +        )
> +        grammars);
> +
> +  libPath = withPlugins (_: tree-sitter.allGrammars);

@afnanenayet thanks for the explanation, both none-officialy-supported files (lua and nix) happened to not have [file associations](https://github.com/afnanenayet/diffsitter/blob/v0.7.1/src/parse.rs#L27), but its easy to add file assocations in the config so i agree with the decision to default to all grammars

my point with using `tree-sitter.builtGrammars` or `tree-sitter-grammars` still stands though
