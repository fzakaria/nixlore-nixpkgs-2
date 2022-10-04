From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: *Flags convert to list from str
Date: Tue, 04 Oct 2022 17:39:52 +0000
Message-ID: <194256.rc987165936@nixpkgs.nixlore.dev>
In-Reply-To: <194256.rc986080798@nixpkgs.nixlore.dev>
References: <194256@nixpkgs.nixlore.dev> <194256.rc986080798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194256#discussion_r987165936
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/megahit/default.nix b/pkgs/applications/science/biology/megahit/default.nix
> @@ -14,7 +14,7 @@ stdenv.mkDerivation rec {
>    nativeBuildInputs = [ cmake ];
>    buildInputs = [ zlib ];
>  
> -  cmakeFlags = lib.optional stdenv.hostPlatform.isStatic [
> +  cmakeFlags = lib.optionals stdenv.hostPlatform.isStatic [

splitting in to a separate pr because i got some ideas
