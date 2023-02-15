From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cppcheck: 2.9.3 -> 2.10
Date: Wed, 15 Feb 2023 22:40:26 +0000
Message-ID: <216533.rc1107806659@nixpkgs.nixlore.dev>
In-Reply-To: <216533.patch.79cac15df042@nixpkgs.nixlore.dev>
References: <216533@nixpkgs.nixlore.dev> <216533.patch.79cac15df042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216533#discussion_r1107806659
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/cppcheck/default.nix b/pkgs/development/tools/analysis/cppcheck/default.nix
> @@ -42,6 +37,16 @@ stdenv.mkDerivation rec {
> [...]
>    '';
>  
> +  doInstallCheck = true;
> +  installCheckPhase = ''
> +    runHook preInstallCheck
> +
> +    echo 'int main() {}' > ./installcheck.cpp
> +    $out/bin/cppcheck ./installcheck.cpp > /dev/null

This won't work when cross compiling, right?
