From: "talw" <talw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cereal: add patch for CVE-2020-11105
Date: Mon, 03 May 2021 12:34:50 +0000
Message-ID: <121574.c831230541@nixpkgs.nixlore.dev>
In-Reply-To: <121574@nixpkgs.nixlore.dev>
References: <121574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121574#issuecomment-831230541
X-GitHub-Login: talw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Result of `nixpkgs-review pr 121574` at [d720aa3](https://github.com/NixOS/nixpkgs/commit/d720aa3809c07804289481f7e2e85640b4192991) run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)
> 
> 2 packages built successfully:
> 2 suggestions:
> * warning: [maintainers-missing](https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md)
>   Package does not have a maintainer. Consider adding yourself?
>   Near pkgs/development/libraries/cereal/default.nix:30:3:
>   ```
>      |
>   30 |   meta = with lib; {
>      |   ^
>   ```
> * error: [no-flags-array](https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-flags-array.md)
>   `cmakeFlagsArray` is only intended to be used in Bash, not as a Nix attribute.
>   Near pkgs/development/libraries/cereal/default.nix:28:3:
>   ```
>      |
>   28 |   cmakeFlagsArray = [ "-DJUST_INSTALL_CEREAL=yes" ];
>      |   ^
>   ```

Regarding `no-flags-array`, I changed `cmakeFlagsArray` to `cmakeFlags`.

Regarding `maintainers-missing` warning, I never used this library before, nor
am I programming in C++, and so I do not think I am qualified to become the
maintainer of this library.  The reason for the PR is that I simply wanted to
lend a helping hand with the CVEs.
