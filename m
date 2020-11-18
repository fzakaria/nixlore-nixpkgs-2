From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maintainers: create sage team
Date: Wed, 18 Nov 2020 02:24:33 +0000
Message-ID: <104083.rc525659865@nixpkgs.nixlore.dev>
In-Reply-To: <104083.patch.ff8338343b3f@nixpkgs.nixlore.dev>
References: <104083@nixpkgs.nixlore.dev> <104083.patch.ff8338343b3f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104083#discussion_r525659865
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/linbox/default.nix b/pkgs/development/libraries/linbox/default.nix
> @@ -74,7 +74,7 @@ stdenv.mkDerivation rec {
>      inherit version;
>      description = "C++ library for exact, high-performance linear algebra";
>      license = stdenv.lib.licenses.lgpl21Plus;
> -    maintainers = [stdenv.lib.maintainers.timokau];
> +    maintainers = with stdenv.lib.maintainers; teams.sage.members;

```suggestion
    maintainers = with stdenv.lib.maintainers; [ ] ++ teams.sage.members;
```
or just ``stdenv.lib.teams.sage.members``

or better use ``with stdenv.lib;`` in the meta block and ``teams.sage.members``. The same applies to a lot of changes. I think all of them are fine but the current changeset adds a lot of unused ``with mainainers;`` which don't do anything and might even confuse some people.
