From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Darwin sandbox breaks Go 1.18 vendor download
Date: Tue, 26 Jul 2022 07:25:14 +0000
Message-ID: <182889.c1195107651@nixpkgs.nixlore.dev>
In-Reply-To: <182889@nixpkgs.nixlore.dev>
References: <182889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/182889#issuecomment-1195107651
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can confirm:

```
% nixpkgs-review pr 182927
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/182927/head:refs/nixpkgs-review/1
remote: Enumerating objects: 7, done.
remote: Counting objects: 100% (7/7), done.
remote: Total 7 (delta 5), reused 7 (delta 5), pack-reused 0
Unpacking objects: 100% (7/7), 647 bytes | 71.00 KiB/s, done.
From https://github.com/NixOS/nixpkgs
 + 728e1c026b4...8bf1e7edb32 refs/pull/182927/head -> refs/nixpkgs-review/1  (forced update)
$ git worktree add /Users/smancill/.cache/nixpkgs-review/pr-182927/nixpkgs 35ab62aca317fa87281b04a06257ee132146524a
Preparing worktree (detached HEAD 35ab62aca31)
Updating files: 100% (31177/31177), done.
HEAD is now at 35ab62aca31 Merge pull request #182787 from fabaff/gau-bump
$ git merge --no-commit --no-ff 8bf1e7edb32097550e43df469aabcc3e9849fed4
Automatic merge went well; stopped before committing as requested
$ nix --experimental-features nix-command build --no-link --keep-going -f /Users/smancill/.cache/nixpkgs-review/pr-182927/build.nix --log-format bar-with-logs --max-jobs 1
source> trying https://github.com/hakluke/hakrawler/archive/2.1.tar.gz
source>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
source>                                  Dload  Upload   Total   Spent    Left  Speed
source>   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
source> 100 23437    0 23437    0     0  25882      0 --:--:-- --:--:-- --:--:-- 71237
source> unpacking source archive /private/tmp/nix-build-source.drv-0/2.1.tar.gz
hakrawler> unpacking sources
hakrawler> unpacking source archive /nix/store/5l9890mpr5cw1dsyk11752l8i24awnxb-source
hakrawler> source root is source
hakrawler> patching sources
hakrawler> configuring
hakrawler> building
hakrawler> go: github.com/PuerkitoBio/goquery@v1.8.0: Get "https://proxy.golang.org/github.com/%21puerkito%21bio/goquery/@v/v1.8.0.mod": x509: OSStatus -26276
hakrawler> go: downloading github.com/gocolly/colly/v2 v2.1.1-0.20220308084714-a61109486557
hakrawler> go: github.com/PuerkitoBio/goquery@v1.8.0: Get "https://proxy.golang.org/github.com/%21puerkito%21bio/goquery/@v/v1.8.0.mod": x509: OSStatus -26276
error: builder for '/nix/store/3kbbc2xhbly0ps4xcf980cn57jcfrzg8-hakrawler-2.1-go-modules.drv' failed with exit code 1
error: 1 dependencies of derivation '/nix/store/77zlrycky59hp0m1kp831jid63z6spsf-hakrawler-2.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/nkfkmj0ymsasyyljvgahd21h6hv5pcc7-review-shell.drv' failed to build

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/182927

1 package failed to build:
hakrawler

error: build log of '/nix/store/77zlrycky59hp0m1kp831jid63z6spsf-hakrawler-2.1.drv' is not available
error: build log of '/nix/store/cfrypzd5vk7mbaaw0j9j78kr0yxlb8hk-hakrawler-2.1' is not available
$ /nix/store/f9vkqzzr2y4s1cw914qd1mcr0adnr3id-nix-2.9.1/bin/nix-shell /Users/smancill/.cache/nixpkgs-review/pr-182927/shell.nix
```
