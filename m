From: "csernazs" <csernazs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix pyspnego
Date: Tue, 16 Aug 2022 18:49:05 +0000
Message-ID: <186903.rc947131946@nixpkgs.nixlore.dev>
In-Reply-To: <186903.rc946777904@nixpkgs.nixlore.dev>
References: <186903@nixpkgs.nixlore.dev> <186903.rc946777904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186903#discussion_r947131946
X-GitHub-Login: csernazs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/k5test/fix-paths.patch b/pkgs/development/python-modules/k5test/fix-paths.patch
> @@ -26,97 +26,100 @@ index e289fac..e2f486a 100644
> [...]
>  --- a/k5test/unit.py
>  +++ b/k5test/unit.py
> -@@ -38,7 +38,7 @@ _KRB_VERSION = None
> +@@ -39,7 +39,7 @@ _KRB_VERSION = None
>   def krb_minversion_test(target_version, problem, provider=None):
>       global _KRB_VERSION
>       if _KRB_VERSION is None:
>  -        _KRB_VERSION = _utils.get_output("krb5-config --version")

This is not the test code for k5test, for that, we could set `PATH` during the build I think. It is the python module which is used by other programs for testing.
If we require that this should be used from `PATH`, we will require the other programs to put the krb5 tools (such as `krb5-config`) to their `PATH` envvar during the check phase.

Is this what you wanted?

I think k5test is opaque from the users point of view.
