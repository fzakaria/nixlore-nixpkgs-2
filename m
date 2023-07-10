From: "plaflamme" <plaflamme@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixVersions.nix_2_15 and nixVersions.nix_2_16 crash on darwin
Date: Mon, 10 Jul 2023 15:48:03 +0000
Message-ID: <241559.c1629229449@nixpkgs.nixlore.dev>
In-Reply-To: <241559@nixpkgs.nixlore.dev>
References: <241559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/241559#issuecomment-1629229449
X-GitHub-Login: plaflamme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm facing the same problem:
```
❯ nix --version
nix (Nix) 2.13.3

❯ nix-info -m
 - system: `"aarch64-darwin"`
 - host os: `Darwin 22.5.0, macOS 13.4.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `"darwin, nixpkgs"`
 - channels(<username>): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`


❯ nix-shell -p nixVersions.nix_2_15
this path will be fetched (0.11 MiB download, 0.48 MiB unpacked):
  /nix/store/122k61dvczlb9hi9ahqs5hfwrj6nbjzk-nix-2.15.1-dev
copying path '/nix/store/122k61dvczlb9hi9ahqs5hfwrj6nbjzk-nix-2.15.1-dev' from 'https://cache.nixos.org'...

[nix-shell:~/]$ nix --version
dyld[23630]: missing symbol called
Abort trap: 6
```
Unfortunately, this also breaks when I run `nix build .` on my flake, so it's not just about upgrading nix itself:
```
❯ nix build .
error: builder for '/nix/store/p3k4f5awhjkk3a7v0q6m5635gs4ym889-options-db.xml.drv' failed with exit code 134;
       last 2 log lines:
       > dyld[26213]: missing symbol called
       > /private/tmp/nix-build-options-db.xml.drv-0/.attr-0l2nkwhif96f51f4amnlf414lhl4rv9vh8iffyp431v6s28gsr90: line 10: 26213 Abort trap: 6           nix-instantiate --store dummy:// --eval --xml --strict --expr '{file}: builtins.fromJSON (builtins.readFile file)' --argstr file /nix/store/ya8i7zqbbgd70v20kg8f8if9bs34jszv-options.json > options.xml
       For full logs, run 'nix log /nix/store/p3k4f5awhjkk3a7v0q6m5635gs4ym889-options-db.xml.drv'.
error: 1 dependencies of derivation '/nix/store/sipdkr2h240rn07ykilsrzhk6jhip9ns-nmd-documents.drv' failed to build
error: 1 dependencies of derivation '/nix/store/ndzwjcmsk52f19lqbnnz9limh4vk3gnq-manual-combined.drv' failed to build
error: 1 dependencies of derivation '/nix/store/h54wi879dprwpgbw9nr3w39ba8k0ma06-man-pages.drv' failed to build
```
Not sure how to debug this problem, I'll probably have to use the same workaround: delete and re-install.
