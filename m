From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darling: Update hash
Date: Fri, 20 Nov 2020 00:28:45 +0000
Message-ID: <101799.c730722554@nixpkgs.nixlore.dev>
In-Reply-To: <101799@nixpkgs.nixlore.dev>
References: <101799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101799#issuecomment-730722554
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I managed to build the derivation on a linux system with your hash. My guess was that this has to do with case sensitivity of the filesystem.
```
% find result/ | tr '[:upper:]' '[:lower:]' | sort | uniq -d
result/src/opendirectory
```
We could use a following workaround (below is running on linux with case-sensitive FS):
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

    # A workaround for case-sensitive filesystems
    mv src/opendirectory/* src/OpenDirectory/
    rmdir src/opendirectory
  '';
}
# nix-build darling.nix                                                                     
these derivations will be built:
  /direct/star+u/veprbl/nix/store/bz7gaqvm0s9zmn66frkilhrlpa5b7qqj-source.drv
building '/direct/star+u/veprbl/nix/store/bz7gaqvm0s9zmn66frkilhrlpa5b7qqj-source.drv'...

trying https://github.com/darlinghq/darling/archive/d2cc5fa748003aaa70ad4180fff0a9a85dc65e9b.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   159  100   159    0     0   1186      0 --:--:-- --:--:-- --:--:--  1177
100 12.5M    0 12.5M    0     0  5197k      0 --:--:--  0:00:02 --:--:-- 6128k
hash mismatch in fixed-output derivation '/direct/star+u/veprbl/nix/store/b2q69zj566wqhy0rg0ff6j6clqrzwb46-source':
  wanted: sha256:0krlrb75fcfa52kx1nvlpyxk060zk2931hfw6g86k5nmzfv9hyxa
  got:    sha256:11b51fw47nl505h63bgx5kqiyhf3glhp1q6jkpb6nqfislnzzkrf
error: build of '/direct/star+u/veprbl/nix/store/bz7gaqvm0s9zmn66frkilhrlpa5b7qqj-source.drv' failed
```
