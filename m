From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jprofiler: new package
Date: Thu, 30 Jun 2022 21:37:54 +0000
Message-ID: <178813.rc911463626@nixpkgs.nixlore.dev>
In-Reply-To: <178813.patch.84a29ac20803@nixpkgs.nixlore.dev>
References: <178813@nixpkgs.nixlore.dev> <178813.patch.84a29ac20803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178813#discussion_r911463626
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

You shouldn't do that. As I've mentioned earlier, this install _**a lot**_ of unnecessary files. If you think that we should keep docs or examples, do this in a separate derivation [output](https://nixos.org/manual/nixpkgs/stable/#sec-multiple-outputs-). Also make sure that there are no redundant libraries for other architectures/platforms.
