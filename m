From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zerobin: update to v1.0.5
Date: Sun, 27 Sep 2020 00:58:14 +0000
Message-ID: <98734.rc495511753@nixpkgs.nixlore.dev>
In-Reply-To: <98734.patch.4c42246cf911@nixpkgs.nixlore.dev>
References: <98734@nixpkgs.nixlore.dev> <98734.patch.4c42246cf911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98734#discussion_r495511753
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/beaker/default.nix b/pkgs/development/python-modules/beaker/default.nix
> @@ -19,14 +19,14 @@
> [...]
>  
>    # The pypy release do not contains the tests
>    src = fetchFromGitHub {
>      owner = "bbangert";
>      repo = "beaker";
>      rev = version;
> -    sha256 = "0xrvg503xmi28w0hllr4s7fkap0p09fgw2wax3p1s2r6b3xjvbz7";
> +    sha256 = "sha256-EragdCvugAGW0/UN8HP0nbnWio7t3pq8YBSkrOJhOhU=";

```suggestion
    sha256 = "059sc7iar90lc2y9mppdis5ddfcxyirz03gmsfb0307f5dsa1dhj";
```
I would prefer not to have sri hashes, for supporting older versions of nix cli

```
$ nix to-base32 sha256-EragdCvugAGW0/UN8HP0nbnWio7t3pq8YBSkrOJhOhU=
059sc7iar90lc2y9mppdis5ddfcxyirz03gmsfb0307f5dsa1dhj
```
