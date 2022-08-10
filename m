From: "afnanenayet" <afnanenayet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] diffsitter: init at 0.7.1
Date: Wed, 10 Aug 2022 13:14:09 +0000
Message-ID: <130835.rc942435768@nixpkgs.nixlore.dev>
In-Reply-To: <130835.rc941145905@nixpkgs.nixlore.dev>
References: <130835@nixpkgs.nixlore.dev> <130835.rc941145905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130835#discussion_r942435768
X-GitHub-Login: afnanenayet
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

I don't think it really matters, the list of supported languages is just a list of tree-sitter grammars I vendored, but there's nothing language specific in the code after running the parser. All that matters is that you're linking a  compatible dynamic library.
