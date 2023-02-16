From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cppcheck: 2.9.3 -> 2.10
Date: Thu, 16 Feb 2023 08:12:51 +0000
Message-ID: <216533.rc1108139139@nixpkgs.nixlore.dev>
In-Reply-To: <216533.rc1107806659@nixpkgs.nixlore.dev>
References: <216533@nixpkgs.nixlore.dev> <216533.rc1107806659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216533#discussion_r1108139139
X-GitHub-Login: rycee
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

I believe it shouldn't be a problem, the tests shouldn't run when doing cross-compilation. See [6.5.9.1.1. doInstallCheck](https://nixos.org/manual/nixpkgs/stable/#var-stdenv-doInstallCheck):

> Cross compiled builds never run tests, no matter how doInstallCheck is set, as the newly-built program won’t run on the platform used to build it.
