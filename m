From: "catap" <catap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jprofiler: new package
Date: Thu, 30 Jun 2022 23:27:20 +0000
Message-ID: <178813.rc911510822@nixpkgs.nixlore.dev>
In-Reply-To: <178813.rc911463626@nixpkgs.nixlore.dev>
References: <178813@nixpkgs.nixlore.dev> <178813.rc911463626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178813#discussion_r911510822
X-GitHub-Login: catap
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

The only things that I can remove is a few libraries for unsupported by nixos architectures. It saves something like 10%-15% of diskspace — nothing from my point of view.

"samples" are available via UI
https://user-images.githubusercontent.com/37775/176794742-e2bc85c7-d489-43f7-ad7e-b58fbc1c2250.png
 of JProfiler => I really don't think that it is a good idea to remove them:
https://user-images.githubusercontent.com/37775/176794761-298babdd-0dd7-4d2f-bf81-e20f157a3241.png
