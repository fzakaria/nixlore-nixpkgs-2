From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: don't set phases
Date: Fri, 03 Feb 2023 01:54:27 +0000
Message-ID: <186899.rc1095271494@nixpkgs.nixlore.dev>
In-Reply-To: <186899.patch.0f337f82a97d@nixpkgs.nixlore.dev>
References: <186899@nixpkgs.nixlore.dev> <186899.patch.0f337f82a97d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186899#discussion_r1095271494
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/common/acme/server/generate-certs.nix b/nixos/tests/common/acme/server/generate-certs.nix
> @@ -11,16 +11,13 @@ let
>  in mkDerivation {
>    name = "test-certs";
>    buildInputs = [ minica ];
> -  phases = [ "buildPhase" "installPhase" ];
>  
> -  buildPhase = ''
> +  buildCommand = ''

is this acceptable?
