From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] sage: 9.4 -> 9.5
Date: Thu, 13 Jan 2022 22:02:23 +0000
Message-ID: <140889.rc784358160@nixpkgs.nixlore.dev>
In-Reply-To: <140889.patch.8ec9a32829f9@nixpkgs.nixlore.dev>
References: <140889@nixpkgs.nixlore.dev> <140889.patch.8ec9a32829f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140889#discussion_r784358160
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/sage/patches/Only-test-external-software-when-all-of-sage-is.patch b/pkgs/applications/science/math/sage/patches/Only-test-external-software-when-all-of-sage-is.patch
> @@ -0,0 +1,46 @@
> [...]
> +         # shared among subprocesses. Thus we use Array class from the
> +         # multiprocessing module.
> +@@ -430,6 +431,8 @@ class AvailableSoftware(object):
> +             sage: 'internet' in available_software # random, optional - internet
> +             True
> +         """
> ++        if not self._autodetect_safe:
> ++            return False

Alternatively, we could change https://github.com/sagemath/sage/blob/3da1b22c253205cc4b22772d861f2ffc3d4b2eb2/src/sage/doctest/parsing.py#L694 to check self.optional_only (which is True if and only if "sage" is not in the "--optional" command line argument). This would also work, but the doctest output would still claim features were detected and the doctest report (https://github.com/sagemath/sage/blob/3da1b22c253205cc4b22772d861f2ffc3d4b2eb2/src/sage/doctest/reporting.py#L155) would incorrectly report that tests depending on auto-detected features were run. Since the present fix only touches files in the `src/sage/doctest` directory, I think it is harmless.

(All of this assumes we'll still be running `sage -t --all --optional=sagemath_doc_html` without basic Sage tests, which is probably something upstream will break every once in a while.)
