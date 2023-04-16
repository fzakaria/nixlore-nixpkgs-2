From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Support building `syncthingtray` on Darwin
Date: Sun, 16 Apr 2023 13:51:32 +0000
Message-ID: <226213.rc1167928935@nixpkgs.nixlore.dev>
In-Reply-To: <226213.rc1167838636@nixpkgs.nixlore.dev>
References: <226213@nixpkgs.nixlore.dev> <226213.rc1167838636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226213#discussion_r1167928935
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/cpp-utilities/default.nix b/pkgs/development/libraries/cpp-utilities/default.nix
> @@ -18,19 +19,23 @@ stdenv.mkDerivation rec {
> [...]
>    preCheck = ''
>      checkFlagsArray+=(
>        "LD_LIBRARY_PATH=$PWD"
>      )
>    '';
> -  doCheck = true;
> +  # tests fail on Darwin
> +  doCheck = stdenv.isLinux;

> I personally don't believe it should be `!stdenv.isDarwin` because the tests can fail on other platforms added in the future as well (e.g. `mingwW64`)

Yes but ideally upstream could improve the situation and make the checks succeed in the future. This is how we force our future selves to check the tests when we add another platform.
