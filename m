From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] moarvm: fix build for darwin
Date: Wed, 10 Nov 2021 01:42:45 +0000
Message-ID: <145020.rc746182286@nixpkgs.nixlore.dev>
In-Reply-To: <145020.rc744682309@nixpkgs.nixlore.dev>
References: <145020@nixpkgs.nixlore.dev> <145020.rc744682309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145020#discussion_r746182286
X-GitHub-Login: jonringer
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

There has been instances in the past where particular large directories have cause quite a bit of time for them to be patched individually.

If it's relatively quick to patch the entire directory, then it's not too much of a concern.
