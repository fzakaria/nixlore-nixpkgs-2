From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] diffsitter: init at 0.7.1
Date: Tue, 09 Aug 2022 10:00:29 +0000
Message-ID: <130835.rc941145905@nixpkgs.nixlore.dev>
In-Reply-To: <130835.patch.0c8ace38c233@nixpkgs.nixlore.dev>
References: <130835@nixpkgs.nixlore.dev> <130835.patch.0c8ace38c233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130835#discussion_r941145905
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

diffsitter has [a list of supported languages](https://github.com/afnanenayet/diffsitter#summary), perhaps it is best to default to only the supported languages

i think it would be easier to just linkFarm from `tree-sitter.builtGrammars` or `tree-sitter-grammars` so we don't need stuff like `getName` or `removeSuffix`
