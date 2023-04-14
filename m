From: "lukego" <lukego@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: duckdb
Date: Fri, 14 Apr 2023 10:29:15 +0000
Message-ID: <226132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226132
X-GitHub-Login: lukego
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

duckdb seems to have broken recently on Linux/x86-64. 

To reproduce on Linux/x86-64:

```
$ nix build nixpkgs/master#duckdb
error: builder for '/nix/store/nqwkcvab4gyjn7lj0lihgm7l1myv92kx-duckdb-0.7.1.drv' failed with exit code 2;
       last 10 log lines:
       >
       > test/sql/function/timestamp/test_icu_strptime.test:55: FAILED:
       > explicitly with message:
       >   0
       >
       > [2196/2196] (100%): test/planner/projection_binding.test
       > ===============================================================================
       > test cases:   2196 |   2194 passed | 2 failed
       > assertions: 223395 | 223393 passed | 2 failed
       >
       For full logs, run 'nix log /nix/store/nqwkcvab4gyjn7lj0lihgm7l1myv92kx-duckdb-0.7.1.drv'.
```

Reproduced also by Hydra (see bottom row row):
![image](https://user-images.githubusercontent.com/13791/232019737-4403b987-6955-4192-8431-d48da228aaf9.png)


### Additional context

Maybe related to #219808.

### Notify maintainers

cc @cpcloud @costrouc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/226132
