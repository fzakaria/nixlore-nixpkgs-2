From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `SDL_mixer` runtime closure pulls in `-dev` packages into games closures
Date: Sun, 18 Sep 2022 11:29:59 +0000
Message-ID: <191770.c1250250115@nixpkgs.nixlore.dev>
In-Reply-To: <191770@nixpkgs.nixlore.dev>
References: <191770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/191770#issuecomment-1250250115
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Quite a few more (900!) development-only files are hiding in unsplit packages. A small sample:
```
$ find $(nix path-info -r $(nix-build -A fheroes2)) | grep -P [.]h$ | shuf | nl | tail -n 10
   882  /nix/store/av4y63bpxkpkbf0p4xbjx2jhdfzn7syl-libcamera-unstable-2022-09-03/include/libcamera/libcamera/libcamera.h
   883  /nix/store/81g68gcdybvncvc52yh0jljjvqslifxh-roc-toolkit-0.1.5/include/roc/context.h
   884  /nix/store/qjlbv6mz337yzjx2xbihg490k3d3dmrp-libcbor-0.9.0/include/cbor/arrays.h
   885  /nix/store/av4y63bpxkpkbf0p4xbjx2jhdfzn7syl-libcamera-unstable-2022-09-03/include/libcamera/libcamera/base/shared_fd.h
   886  /nix/store/q1a4jzkb5k7wniv6bdvnqjmzyvrpr7na-avahi-0.8/include/avahi-client/lookup.h
   887  /nix/store/n4lkr36d9fdbk4mkz211lkb4bbr8rzds-xorgproto-2021.5/include/X11/PM/PM.h
   888  /nix/store/57m7npgpgv66hnvicmpfdznrj6f0aiad-liburcu-0.13.2/include/urcu/arch/alpha.h
   889  /nix/store/57m7npgpgv66hnvicmpfdznrj6f0aiad-liburcu-0.13.2/include/urcu-call-rcu.h
   890  /nix/store/81g68gcdybvncvc52yh0jljjvqslifxh-roc-toolkit-0.1.5/include/roc/log.h
   891  /nix/store/6jpmlccjimzycdwhzc9rwpqff7yng9gm-libvisual-0.4.0/include/libvisual-0.4/libvisual/lvconfig.h
```
