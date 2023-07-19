From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] setup-hooks/strip: parallelise stripping
Date: Wed, 19 Jul 2023 21:33:14 +0000
Message-ID: <207101.c1642786438@nixpkgs.nixlore.dev>
In-Reply-To: <207101@nixpkgs.nixlore.dev>
References: <207101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207101#issuecomment-1642786438
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you! That prints the following error:

```diff
extra-utils> stripping (with command  and flags -s) in  /nix/store/2gfapyy8nldpm7sj0mw88454fwzb995m-extra-utils/lib /nix/store/2gfapyy8nldpm7sj0mw88454fwzb995m-extra-utils/bin
extra-utils> find: 'standard output': Broken pipe
extra-utils> find: write error
extra-utils> xargs: option requires an argument -- 's'
extra-utils> Try 'xargs --help' for more information.
```

It looks like `runCommand` there uses `stdenvNoCC` rather than `stdenv` and probably uses `busybox` for `find` / `xargs` and friends.
