From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jprofiler: new package
Date: Fri, 01 Jul 2022 08:19:09 +0000
Message-ID: <178813.rc911732124@nixpkgs.nixlore.dev>
In-Reply-To: <178813.rc911463626@nixpkgs.nixlore.dev>
References: <178813@nixpkgs.nixlore.dev> <178813.rc911463626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178813#discussion_r911732124
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/java/jprofiler/default.nix b/pkgs/development/tools/java/jprofiler/default.nix
> @@ -0,0 +1,100 @@
> [...]
> +
> +  linux = stdenv.mkDerivation {
> +    inherit pname version src;
> +
> +    nativeBuildInputs = [ makeWrapper ];
> +
> +    installPhase = ''
> +      cp -r . $out

It's not the issue of occupied space (although, this could be annoying given that Hydra could rebuild this package frequently and waste a lot of unneeded space across multiple derivations). The issue here is the files that are not supposed to be there because they are functionally meaningless, as the case with libraries and executable which will never run. 

As for examples and documentations, I still think that a separate output would be preferable. Your justification to use examples from the GUI makes sense too. I'll leave it up to you.
