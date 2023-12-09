From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] tests.trivial-builders.references: refactor and move expressions into trivial-builders/test/references
Date: Sat, 09 Dec 2023 01:46:35 +0000
Message-ID: <204462.rc1421203031@nixpkgs.nixlore.dev>
In-Reply-To: <204462.patch.7950a226f658@nixpkgs.nixlore.dev>
References: <204462@nixpkgs.nixlore.dev> <204462.patch.7950a226f658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204462#discussion_r1421203031
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders/test/default.nix b/pkgs/build-support/trivial-builders/test/default.nix
> @@ -14,21 +14,24 @@
> [...]
>    overriding = callPackage ../test-overriding.nix {};
> +  # VM test not supported beyond linux yet
>    references =
> -    # VM test not supported beyond linux yet
>      if stdenv.hostPlatform.isLinux
> -    then callPackage ./references.nix {}
> +    then references
>      else null;

```suggestion
    else {};
```

It seems that this would please ofborg:
https://github.com/NixOS/nixpkgs/pull/204462/checks?check_run_id=19453355734
