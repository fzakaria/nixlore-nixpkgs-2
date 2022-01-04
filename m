From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] janet: 1.16.1 -> 1.20.0
Date: Tue, 04 Jan 2022 03:37:27 +0000
Message-ID: <150618.rc777808256@nixpkgs.nixlore.dev>
In-Reply-To: <150618.rc777322679@nixpkgs.nixlore.dev>
References: <150618@nixpkgs.nixlore.dev> <150618.rc777322679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150618#discussion_r777808256
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/janet/default.nix b/pkgs/development/interpreters/janet/default.nix
> @@ -1,28 +1,15 @@
> [...]
> -  postPatch = ''
> -    substituteInPlace jpm \
> -      --replace '/usr/bin/env janet' $out/bin/janet \
> -      --replace /usr/local/lib/janet $out/lib \
> -      --replace /usr/local           $out
> -
> -    substituteInPlace janet.1 \
> -      --replace /usr/local/lib/janet $out/lib

I mean `(dyn :syspath)` and it is `/nix/store/491jv1pqvlbkg04wjf933k6dka9snqrg-janet-1.19.2/lib/janet`, so the sentence should be like following:

```diff
- defaults to /usr/local/lib/janet on Linux/Posix, and C:/Janet/Library on Windows.
+ defaults to /nix/store/491jv1pqvlbkg04wjf933k6dka9snqrg-janet-1.19.2/lib/janet.
```
