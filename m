From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bomber-go: 0.3.4 -> 0.4.4
Date: Tue, 22 Aug 2023 10:05:15 +0000
Message-ID: <250730.r1589064900@nixpkgs.nixlore.dev>
In-Reply-To: <250730@nixpkgs.nixlore.dev>
References: <250730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250730#pullrequestreview-1589064900
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see this:

```bash
$ nix build --extra-experimental-features nix-command no-url-literals --no-link --keep-going --no-allow-import-from-derivation --option build-use-sandbox relaxed -f /home/fab/.cache/nixpkgs-review/pr-250730/build.nix
error: builder for '/nix/store/mwgaq755idwj7dsy9y6v0330sq9cis10-bomber-go-0.4.4.drv' failed with exit code 1;
       last 10 log lines:
       > github.com/devops-kung-fu/bomber/lib/enrichment.Enrich({0xc00005d400, 0x4, 0x4})
       >      /build/source/lib/enrichment/epss.go:29 +0x457
       > github.com/devops-kung-fu/bomber/lib/enrichment.TestEnrich(0x0?)
       >       /build/source/lib/enrichment/epss_test.go:26 +0x65
       > testing.tRunner(0xc000138680, 0x761f28)
       >    /nix/store/54qksp8q7lwwhpjyxqbhzvrmn883gkpy-go-1.20.7/share/go/src/testing/testing.go:1576 +0x10b
       > created by testing.(*T).Run
       >         /nix/store/54qksp8q7lwwhpjyxqbhzvrmn883gkpy-go-1.20.7/share/go/src/testing/testing.go:1629 +0x3ea
       > FAIL github.com/devops-kung-fu/bomber/lib/enrichment 0.004s
       > FAIL
       For full logs, run 'nix-store -l /nix/store/mwgaq755idwj7dsy9y6v0330sq9cis10-bomber-go-0.4.4.drv'.
error: 1 dependencies of derivation '/nix/store/k0jxphg53q9qv4h5kk7xmk68mnfkpj6b-review-shell.drv' failed to build
```
