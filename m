From: "aij" <aij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ceph: 15.2.10 -> 16.2.1
Date: Wed, 28 Apr 2021 11:52:44 +0000
Message-ID: <120071.rc622100984@nixpkgs.nixlore.dev>
In-Reply-To: <120071.rc617985680@nixpkgs.nixlore.dev>
References: <120071@nixpkgs.nixlore.dev> <120071.rc617985680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120071#discussion_r622100984
X-GitHub-Login: aij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/ceph/default.nix b/pkgs/tools/filesystems/ceph/default.nix
> @@ -182,6 +196,8 @@ in rec {
>        "-DWITH_TESTS=OFF"
>        # TODO breaks with sandbox, tries to download stuff with npm
>        "-DWITH_MGR_DASHBOARD_FRONTEND=OFF"
> +      # WITH_XFS has been set default ON from Ceph 16, keeping it optional in nixpkgs for now
> +      ''-DWITH_XFS=${if optLibxfs != null then "ON" else "OFF"}''

I'm not sure how this is an instance of "Overriding packages with null". 

`optLibxfs` is defined above as

```
let
  shouldUsePkg = pkg: if pkg != null && pkg.meta.available then pkg else null;
  # ...
  optLibxfs = shouldUsePkg libxfs;
```

`libxfs` is defined in `all-packages.nix` as:
```
  xfsprogs = callPackage ../tools/filesystems/xfsprogs { };
  libxfs = xfsprogs.dev;
```

`xfsprogs/default.nix` in turn has:

```
stdenv.mkDerivation rec {
#...
  outputs = [ "bin" "dev" "out" "doc" ];
# ...
  meta = with lib; {
#...
    platforms = platforms.linux;
```

I don't have a non-Linux system to test on, but I'm guessing `libxfs.meta.available` would be false on non-Linux rather than `libxfs` being null.

I don't see any relevant overriding happening.

@SuperSandro2000 Could you elaborate further on what the anti-pattern is? (especially if you consider this a blocker) Is defining a separate variable that can be `null` a problem?
