From: "kubukoz" <kubukoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] scala-cli: init at 0.0.7
Date: Mon, 25 Oct 2021 15:05:43 +0000
Message-ID: <142850.rc735695762@nixpkgs.nixlore.dev>
In-Reply-To: <142850.rc735670919@nixpkgs.nixlore.dev>
References: <142850@nixpkgs.nixlore.dev> <142850.rc735670919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142850#discussion_r735695762
X-GitHub-Login: kubukoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/scala-cli/default.nix b/pkgs/development/tools/build-managers/scala-cli/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +      homepage = "https://scala-cli.virtuslab.com";
> +      downloadPage = "https://github.com/VirtusLab/scala-cli/releases/v${version}";
> +      license = licenses.asl20;
> +      description = "Command-line tool to interact with the Scala language";
> +      maintainers = [ maintainers.kubukoz ];
> +      platforms = builtins.attrNames assets;
> +    };
> +}

I wanted to avoid using `with` as it's supposedly an anti-pattern for tooling (harder to statically analyze code because symbols can come from any of the `with` expressions), but I'll follow this change
