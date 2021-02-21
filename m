From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Staging next
Date: Sun, 21 Feb 2021 19:15:05 +0000
Message-ID: <113757.c782909832@nixpkgs.nixlore.dev>
In-Reply-To: <113757@nixpkgs.nixlore.dev>
References: <113757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113757#issuecomment-782909832
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems the sqlalchemy test is broken in here:

```
_______________ ParseConnectTest.test_pyodbc_extra_connect_azure _______________
Traceback (most recent call last):
  File "/build/SQLAlchemy-1.3.20/test/dialect/mssql/test_engine.py", line 171, in test_pyodbc_extra_connect_azure
    eq_(
  File "/nix/store/rilhjxxzz34axgs9jq831l94fbxx4y8g-python3.8-SQLAlchemy-1.3.20/lib/python3.8/site-packages/sqlalchemy/testing/assertions.py", line 237, in eq_
    assert a == b, msg or "%r != %r" % (a, b)
AssertionError: False != True
assert False == True
  +False
  -True

[…]

FAILED test/dialect/mssql/test_engine.py::ParseConnectTest::test_pyodbc_extra_connect_azure
========== 1 failed, 10256 passed, 1156 skipped in 435.61s (0:07:15) ===========
builder for '/nix/store/10p9ni3gc9ccnygfxaxcw1xi9349wq5s-python3.8-SQLAlchemy-1.3.20.drv' failed with exit code 1
cannot build derivation '/nix/store/7s9kqmaq1sb5rbrc2gsrys2q637mr7qa-python3.8-factory_boy-3.2.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/2kjdlbarj89h3mrr7i1nq3lkfcibwm1w-python3.8-pytest-randomly-3.5.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/72lm08l962frmw53cnb49jpcrarcf56a-python3.8-fonttools-4.20.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/rjv9npxhhlx5j2hjgglp9zsfbzczfvrg-liberation-fonts-2.1.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/c1rd7lf9f0yb70nfy1m4hksz1i4smzg3-python3-3.8.8-env.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/xxkdfydrzpvb7g1brwwiil4s3icig0wg-fc-00-nixos-cache.conf.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/297kckfjz43q4a1kynsalwz6ciaskvvy-xserver.conf.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/adq4f1gw1c2azddq16d8zfrqsg9vb8ca-fontconfig-conf.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/xv8vkqhg5ni71h9psrw8kvgsmpcrra3i-xserver-wrapper.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/zy1ivk39zy2g8xsmqwnfd7i4w6wvpdbz-fontconfig-etc.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/xzvvzzr0kmx1rfz5pgki01bpsd1zmwvn-lightdm.conf.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/hhsp1n97yrg1zdxaz1s2l281by07z8sc-etc.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/b1cl3mays2ci3rq234j11i3m6dgqh3ap-nixos-system-machine-21.05.git.62f8f3674ea.drv': 1 dependencies couldn't be built
```
