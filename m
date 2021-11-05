From: "dramaturg" <dramaturg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ZERO Hydra Failures 21.11
Date: Fri, 05 Nov 2021 12:35:19 +0000
Message-ID: <144627.c961861333@nixpkgs.nixlore.dev>
In-Reply-To: <144627@nixpkgs.nixlore.dev>
References: <144627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/144627#issuecomment-961861333
X-GitHub-Login: dramaturg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @dramaturg `nix-shell maintainers/scripts/check-hydra-by-maintainer.nix --argstr maintainer dramaturg` is very very nice but does it only check `x86_64_linux` or does it only check the host you're on (which in my case is also `x86_64_linux`)?

True. I just found out you can pass the architecture to `hydra-check` - so if you take the `nix-shell` command printed by the script and add an argument you can check other archs:
```
$ nix-shell -p hydra-check --run "hydra-check --arch=aarch64-linux openssl openttd"
Build Status for nixpkgs.openssl.aarch64-linux on unstable
✔ openssl-1.0.2q from 2018-12-22 - https://hydra.nixos.org/build/86211048
Build Status for nixpkgs.openttd.aarch64-linux on unstable
✔ openttd-1.8.0 from 2018-12-22 - https://hydra.nixos.org/build/86224141
```
(note those quotes)
((or amend the script to include that argument))
