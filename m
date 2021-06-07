From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-sdk-cpp: propagate libraries
Date: Mon, 07 Jun 2021 00:26:10 +0000
Message-ID: <125969.rc646209956@nixpkgs.nixlore.dev>
In-Reply-To: <125969.patch.a1c9a51fa7a1@nixpkgs.nixlore.dev>
References: <125969@nixpkgs.nixlore.dev> <125969.patch.a1c9a51fa7a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125969#discussion_r646209956
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/aws-sdk-cpp/default.nix b/pkgs/development/libraries/aws-sdk-cpp/default.nix
> @@ -25,15 +25,21 @@ stdenv.mkDerivation rec {
> [...]
> -  propagatedBuildInputs = [ aws-c-cal aws-c-io ];
> +  propagatedBuildInputs = [
> +    aws-c-cal
> +    aws-c-event-stream
> +    aws-c-io
> +    aws-c-common
> +    aws-checksums
> +    s2n-tls

Can we clean those up from depending packages?
