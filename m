From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyrodigal: init
Date: Tue, 08 Aug 2023 19:46:09 +0000
Message-ID: <243541.c1670212219@nixpkgs.nixlore.dev>
In-Reply-To: <243541@nixpkgs.nixlore.dev>
References: <243541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243541#issuecomment-1670212219
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm sorry I forgot to come back to this for so long. There are two more changes I'd like to suggest, and then this LGTM.

First, this is my mistake. The sandboxProfile section needs to be:
```
  # Used by archspec to detect the CPU when importing pyrodigal.
  sandboxProfile = ''
    (allow process-exec (literal "/usr/sbin/sysctl"))
  '';
```
The comment has to be outside of the profile.

Second, the tests were either failing because something is wrong when running `setup.py test` or because the Cython built modules cannot be found on the PYTHONPATH. The following should fix it:

```
  nativeCheckInputs = [ unittestCheckHook ];

  preCheck = ''
    # run tests from the build output directory so that cython modules
    # can be imported
    cd "$out/${python.sitePackages}"
  '';
```
after adding `unittestCheckHook` and `python` to the argument list at the top.
