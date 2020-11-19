From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darling: Update hash
Date: Thu, 19 Nov 2020 22:45:27 +0000
Message-ID: <101799.c730683891@nixpkgs.nixlore.dev>
In-Reply-To: <101799@nixpkgs.nixlore.dev>
References: <101799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101799#issuecomment-730683891
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
# cat darling.nix
with import <nixpkgs> {};

fetchzip {
   url = "https://github.com/darlinghq/darling/archive/d2cc5fa748003aaa70ad4180fff0a9a85dc65e9b.tar.gz";
   sha256 = "0krlrb75fcfa52kx1nvlpyxk060zk2931hfw6g86k5nmzfv9hyxa";
   postFetch = ''
     # Get rid of case conflict
     mkdir $out
    cd $out
    tar -xzf $downloadedFile --strip-components=1
    rm -r $out/src/libm
  '';
}
# nix-build darling.nix -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/4f3475b113c93d204992838aecafa89b1b3ccfde.tar.gz
these derivations will be built:
  /nix/store/3gsv7n0n25h7f9k6vmnq42ssjlbyk823-source.drv
building '/nix/store/3gsv7n0n25h7f9k6vmnq42ssjlbyk823-source.drv'...

trying https://github.com/darlinghq/darling/archive/d2cc5fa748003aaa70ad4180fff0a9a85dc65e9b.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   159  100   159    0     0    703      0 --:--:-- --:--:-- --:--:--   706
100 12.5M    0 12.5M    0     0  5154k      0 --:--:--  0:00:02 --:--:-- 5967k
hash mismatch in fixed-output derivation '/nix/store/a18g6gvfs8xbw33a9hq9nh3g3sl8r83p-source':
  wanted: sha256:0krlrb75fcfa52kx1nvlpyxk060zk2931hfw6g86k5nmzfv9hyxa
  got:    sha256:11b51fw47nl505h63bgx5kqiyhf3glhp1q6jkpb6nqfislnzzkrf
error: build of '/nix/store/3gsv7n0n25h7f9k6vmnq42ssjlbyk823-source.drv' failed
```
