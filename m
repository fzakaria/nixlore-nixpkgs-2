From: "ludovicc" <ludovicc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arrow-cpp: 0.17.1 -> 1.0.0
Date: Sun, 09 Aug 2020 12:44:35 +0000
Message-ID: <94849.c671047645@nixpkgs.nixlore.dev>
In-Reply-To: <94849@nixpkgs.nixlore.dev>
References: <94849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94849#issuecomment-671047645
X-GitHub-Login: ludovicc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm trying to review this PR on Darwin, but I'm having trouble from some upstream dependencies:

`nix-shell -p nixpkgs-review --run "nixpkgs-review pr 94849"`

[...]

```
$ nix build --no-link --keep-going --option build-use-sandbox relaxed -f /Users/lclaude/.cache/nixpkgs-review/pr-94849-1/build.nix
builder for '/nix/store/cayzbjkbcfpa8sic0vrnjz7v5xajbmb3-arpack-3.7.0.drv' failed with exit code 2; last 10 log lines:
           1 - dnsimp_tst (SEGFAULT)
      2 - bug_1315_single_tst (Child aborted)
        3 - bug_1315_double_tst (Child aborted)
        4 - bug_1323_tst (SEGFAULT)
            5 - bug_58_double_tst (SEGFAULT)
       6 - bug_79_double_complex_tst (SEGFAULT)
       7 - bug_142_tst (SEGFAULT)
     8 - bug_142_gen_tst (SEGFAULT)
  Errors while running CTest
  make: *** [Makefile:114: test] Error 8
cannot build derivation '/nix/store/mc08m835f15a8b8hsq0fwhvhvcqsg9c1-julia-0.7.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/bb8yvm3zshizccxnc4d1ymahq998mqi8-julia-1.0.4.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/0xam4h8xzd7qgig0qvxmmw2dccgysz34-julia-1.1.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/6jv7ayjf2ywg4g82pv4bw6xppvia678b-julia-1.3.1.drv': 1 dependencies couldn't be built
builder for '/nix/store/dg7x4qi09kw0mfd3ijn0rkmcx9xq6dc2-chronos-maven-deps.drv' failed with exit code 22; last 10 log lines:
    0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
  curl: (22) The requested URL returned error: 501 HTTPS Required
    % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                   Dload  Upload   Total   Spent    Left  Speed
    0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
  curl: (22) The requested URL returned error: 404 Not Found
    % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                   Dload  Upload   Total   Spent    Left  Speed
    0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
  curl: (22) The requested URL returned error: 403 Forbidden
```
