From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Reintroduce lib output for systemd
Date: Fri, 02 Oct 2020 15:30:31 +0000
Message-ID: <99382.c702801091@nixpkgs.nixlore.dev>
In-Reply-To: <99382@nixpkgs.nixlore.dev>
References: <99382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99382#issuecomment-702801091
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The "problematic" patch that causes these issues is https://github.com/systemd/systemd/commit/9c5bb2033db0c0927593b929ff760b69295a9f70

The systemd folks are refactoring the path-related code and AFAIK `sd-path` should be the source of truth of all path-prefix related things after that refactoring is complete. But it's not there yet.

As it adds a reference to `src/basic/path-lookup.h` (which has references to both `PREFIX` and `ROOTPREFIX`, which we both set to `$out`)  to `libsystemd/sd-path/sd-path.c`
it causes `systemd.lib` to depend on `systemd.out`

It also directly pulls in `ROOTPREFIX` , `USER_DATA_UNIT_PATH` , `SYSTEM_DATA_UNIT_PATH` , `SYSTEM_GENERATOR_PATH` `USER_GENERATOR_PATH`,   which also all  refer to `$out` 

Three ideas:

1.  Revert https://github.com/systemd/systemd/commit/9c5bb2033db0c0927593b929ff760b69295a9f70 as non of these code paths are actively used in systemd as of 246. It's not sustainable but it will quickly fix our issues

2.  Patch both `path-lookup.h/path-lookup.c` and `sd-path.c` to not refer to `PREFIX` and `ROOTPREFIX` but to `/run/current-system/systemd` consistently

3. don't do anything. Simply return  the `lib` output without fixing the cycle, and fix https://github.com/NixOS/nix/issues/494 instead

I honestly don't see upstream accommodating us here.  As they don't think it's problematic to have references between `libsystemd` and `systemd` proper.   So option 3 sounds very attractive as we do not have to keep playing cat and mouse with changes inside systemd.
