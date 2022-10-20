From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] diffsitter: init at 0.7.1
Date: Thu, 20 Oct 2022 02:59:58 +0000
Message-ID: <130835.rc1000097315@nixpkgs.nixlore.dev>
In-Reply-To: <130835.rc941145905@nixpkgs.nixlore.dev>
References: <130835@nixpkgs.nixlore.dev> <130835.rc941145905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130835#discussion_r1000097315
X-GitHub-Login: bbigras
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

> i think it would be easier to just linkFarm from `tree-sitter.builtGrammars` or `tree-sitter-grammars` so we don't need stuff like `getName` or `removeSuffix`

@figsoda: if it's good enough for tree-sitter (https://github.com/NixOS/nixpkgs/blob/aa07b78b9606daf1145a37f6299c6066939df075/pkgs/development/tools/parsing/tree-sitter/default.nix#L85-L104) could we just merge this and have another PR later to improve both packages?

This PR is getting old.
