From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] moarvm: fix build for darwin
Date: Mon, 08 Nov 2021 18:32:30 +0000
Message-ID: <145020.rc744990601@nixpkgs.nixlore.dev>
In-Reply-To: <145020.rc744682309@nixpkgs.nixlore.dev>
References: <145020@nixpkgs.nixlore.dev> <145020.rc744682309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145020#discussion_r744990601
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/rakudo/moarvm.nix b/pkgs/development/interpreters/rakudo/moarvm.nix
> @@ -10,6 +10,17 @@ stdenv.mkDerivation rec {
>      sha256 = "sha256-fzSHpw6Ld74OTi8SsUxJ9qAdA3jglAyGlYyQFsSVrXU=";
>     };
>  
> +  postPatch = ''
> +    patchShebangs .

Why? There are something like 20 of them. Shouldn't pretty much all scripts be fixed as a matter of course? Missing one has obvious results on linux because of the sandbox, but on macos, largely without that protection, it causes subtle problems.
