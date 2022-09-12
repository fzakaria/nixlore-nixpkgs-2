From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mongodb-6_0: init at 6.0.1
Date: Mon, 12 Sep 2022 00:29:03 +0000
Message-ID: <190548.rc967913664@nixpkgs.nixlore.dev>
In-Reply-To: <190548.patch.9201d1163ed9@nixpkgs.nixlore.dev>
References: <190548@nixpkgs.nixlore.dev> <190548.patch.9201d1163ed9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190548#discussion_r967913664
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nosql/mongodb/mongodb.nix b/pkgs/servers/nosql/mongodb/mongodb.nix
> @@ -121,7 +174,10 @@ in stdenv.mkDerivation rec {
>      runHook postInstallCheck
>    '';
>  
> -  installTargets = if (versionAtLeast version "4.4") then "install-core" else "install";
> +  installTargets =
> +    if (versionAtLeast version "6.0") then "install-devcore"

Hmm, may be interesting if we standardize around a single installation target in the future.
