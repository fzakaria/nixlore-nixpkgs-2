From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flyctl: add installCheckPhase to test binary successfully runs after build
Date: Wed, 11 May 2022 03:56:37 +0000
Message-ID: <172428.c1123155668@nixpkgs.nixlore.dev>
In-Reply-To: <172428@nixpkgs.nixlore.dev>
References: <172428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172428#issuecomment-1123155668
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That seem to work, but still fails. No useful error message:

```
[nix-shell:~/.cache/nixpkgs-review/pr-172428-2]$ nix-build nixpkgs/ -A flyctl.tests
this derivation will be built:
  /nix/store/x9smfa2spcdz0ha00b2pwnk7vmqqgm5k-flyctl-0.0.323-test-version.drv
building '/nix/store/x9smfa2spcdz0ha00b2pwnk7vmqqgm5k-flyctl-0.0.323-test-version.drv'...
error: builder for '/nix/store/x9smfa2spcdz0ha00b2pwnk7vmqqgm5k-flyctl-0.0.323-test-version.drv' failed with exit code 1
```

Maybe because it contains more than just the version?

```
[nix-shell:~/.cache/nixpkgs-review/pr-172428-2]$ flyctl version
flyctl v0.0.323 linux/amd64 Commit: v0.0.323 BuildDate: 1970-01-01T00:00:00Z
```
