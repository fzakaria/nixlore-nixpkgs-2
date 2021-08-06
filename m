From: "exarkun" <exarkun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pythonPackages.twisted: 20.3.0 -> 21.7.0
Date: Fri, 06 Aug 2021 23:15:01 +0000
Message-ID: <132900.c894561756@nixpkgs.nixlore.dev>
In-Reply-To: <132900@nixpkgs.nixlore.dev>
References: <132900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132900#issuecomment-894561756
X-GitHub-Login: exarkun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `python3Packages.klein` was already broken but now the tests fail earlier with:
>
> ```
> builder for '/nix/store/kh4q0m6gwq0p0bvb3wmrn4hn6v5gds92-python3.9-klein-17.10.0.drv' failed with exit code 1; last 10 log lines:
>       raise excValue.with_traceback(excTraceback)
>     File "/nix/store/ivyddgcrkm01y46s9wg1mrhgmshb87hv-python3.9-klein-17.10.0/lib/python3.9/site-packages/klein/test/test_resource.py", line 13, in <module>
>       from twisted.python.compat import _PY3, unicode
>   builtins.ImportError: cannot import name '_PY3' from 'twisted.python.compat' (unknown location)
> 
>   klein.test.test_resource
>   -------------------------------------------------------------------------------
>   Ran 27 tests in 0.044s
> 
>   FAILED (errors=2, successes=25)
> ```
Okay.  I have a branch that upgrades klein, too, to deal with this.  It needs https://github.com/NixOS/nixpkgs/pull/132944 first though.
