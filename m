From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: don't set phases
Date: Sun, 05 Feb 2023 10:46:46 +0000
Message-ID: <186899.rc1096662337@nixpkgs.nixlore.dev>
In-Reply-To: <186899.rc1095271494@nixpkgs.nixlore.dev>
References: <186899@nixpkgs.nixlore.dev> <186899.rc1095271494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186899#discussion_r1096662337
X-GitHub-Login: Stunkymonkey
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

I do like to get `phases` deprecated, but I do not like the general approach in this PR. I already did some other PR which fixes some problems nicer.

Most of the remaining packages require external setup file, which can not be easily tested by the CI.
I could provide fixes, but mostly they are untested: https://github.com/NixOS/nixpkgs/pull/213235
Any suggestions on how to proceed with these packages?

Linking the issue to the PR: https://github.com/NixOS/nixpkgs/issues/28910
