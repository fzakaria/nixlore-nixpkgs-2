From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: add buildPlatformCanExecuteHostPlatform
Date: Fri, 10 Mar 2023 08:15:25 +0000
Message-ID: <220435.rc1132068351@nixpkgs.nixlore.dev>
In-Reply-To: <220435.patch.9a1683e201ba@nixpkgs.nixlore.dev>
References: <220435@nixpkgs.nixlore.dev> <220435.patch.9a1683e201ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220435#discussion_r1132068351
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/default.nix b/pkgs/stdenv/generic/default.nix
> @@ -77,6 +77,8 @@ let
>  
>    stdenv = (stdenv-overridable argsStdenv);
>  
> +  buildCanExecuteHost = buildPlatform.canExecute hostPlatform;

I view this file as almost completely oblivious of internals of `buildPlatform` or `hostPlatform`. There is one exception (which we would probably want to remove eventually in favour of explicit `stdenv.hostPlatform.isx86_64` & co.):

```nix
      inherit (hostPlatform)
        isDarwin isLinux isSunOS isCygwin isBSD isFreeBSD isOpenBSD
        isi686 isx86_32 isx86_64
        is32bit is64bit
        isAarch32 isAarch64 isMips isBigEndian;
```

There is certain charm of being able to grep for `hostPlatform` or `buildPlatform` to see where we peek at the implementation details when building things in individual packages.

The above 2 points very weakly push me to say that I prefer explicit `stdenv.buildPlatform.canExecute stdenv.hostPlatform` slightly more than external helper.

But then again I almost never use it myself.
