From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] libhwy: fix build on aarch64
Date: Mon, 31 Jul 2023 14:27:10 +0000
Message-ID: <246333.rc1279381517@nixpkgs.nixlore.dev>
In-Reply-To: <246333.patch.e6133a81c818@nixpkgs.nixlore.dev>
References: <246333@nixpkgs.nixlore.dev> <246333.patch.e6133a81c818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246333#discussion_r1279381517
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libhwy/default.nix b/pkgs/development/libraries/libhwy/default.nix
> @@ -10,6 +10,14 @@ stdenv.mkDerivation rec {
>      rev = version;
>      hash = "sha256-Gym2iHq5ws9kuG4HWSQndD8hVugV4USZt6dUFnEkLwY=";
>    };
> +  patches = [

LGTM

I suggest adding a small comment here referring upstream issue: https://github.com/google/highway/issues/1613 . That way if should be easier to evaluate if the patch is worth keeping on next update.

Another option is to try to pull in forward-fix (committed upstream a few hours ago): https://github.com/google/highway/commit/7ad89efa911cb906ccf3f78fe510db415e921801 . Don't know if it applies cleanly and passes the tests. Might not,
