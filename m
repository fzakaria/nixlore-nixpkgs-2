From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] nixos/syncoid: enable N:N dataset mappings
Date: Mon, 21 Feb 2022 03:49:47 +0000
Message-ID: <147559.c1046445837@nixpkgs.nixlore.dev>
In-Reply-To: <147559@nixpkgs.nixlore.dev>
References: <147559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147559#issuecomment-1046445837
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lopsided98 yes it's a "likely", but please let's dive in a bit to understand why. I hope that I won't make too many mistakes nor make it too hard to follow.

AFAIU, the stability of the UID/GID is not the side-effect of a secondary performance optimization, it is a conscious goal to minimize the number of chown()s on directories like `StateDirectory=`, so IMHO this need for stable UID/GIDs will never go away. Sure the logic might change but then the crash would need to happen during that precise `systemd` update (very unlikely).

The current logic (in [`pick_uid()`](https://github.com/systemd/systemd/blob/a4e27f051a0d8e47a9927421d8e6a5234fef924d/src/core/dynamic-user.c#L179-L194)) to reach that goal cannot be perfect, it is limited by the quality of the hash ([SipHash](https://en.wikipedia.org/wiki/SipHash) currently) and the maximum size of the pool (usually ~4000). 
```
PHASE_SUGGESTED,  /* the first phase, reusing directory ownership UIDs */
PHASE_HASHED,     /* the second phase, deriving a UID from the username by hashing */
PHASE_RANDOM,     /* the last phase, randomly picking UIDs */
```

So, AFAIU, to cause a security problem one would need to:
1. Act when booting just after a crash of `systemd` which happened while a `syncoid` service was running (can happen, power outages happen and `syncoid` services usually run for a few minutes each hour).
2. Take control of a vulnerable service and act before that `syncoid` service runs again (usually one hour).
3. That vulnerable service must have the Unix (and maybe AppArmor/SELinux) permissions to access `/dev/zfs` (by default NixOS comes without AppArmor/SELinux and with `rw-rw-rw- root:root`, too bad).
4. That vulnerable service's name must have a hash clashing with the hash of:
    1. Either the name of that `syncoid` service.
    2. Or the name of another running service, and must then acquire by chance the UID of that `syncoid` service (100 chances out of ~4000 usually)
  (all this sounds virtually impossible, only the `root` user controls the service name, not a non-`root` vulnerable service, otherwise it's already game over anyway)

#### Possible mitigations
- Restrict `/dev/zfs` to `rw-rw---- root:zfs` and add `syncoid`/`sanoid` services and other legitimate users to the `zfs` Unix group.
