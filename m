From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fusesoc: init at 1.12.0
Date: Sun, 07 May 2023 23:17:13 +0000
Message-ID: <215001.rc1186929888@nixpkgs.nixlore.dev>
In-Reply-To: <215001.patch.601006e6ba3f@nixpkgs.nixlore.dev>
References: <215001@nixpkgs.nixlore.dev> <215001.patch.601006e6ba3f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215001#discussion_r1186929888
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/okonomiyaki/default.nix b/pkgs/development/python-modules/okonomiyaki/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  propagatedBuildInputs = [ distro attrs jsonschema six zipfile2 ];
> +
> +  postPatch = ''
> +    substituteInPlace okonomiyaki/runtimes/tests/test_runtime.py \
> +      --replace 'runtime_info = PythonRuntime.from_running_python()' 'raise unittest.SkipTest() #'
> +  '';
> +
> +  checkInputs = [ hypothesis mock packaging testfixtures ];

Not sure how to disable those tests for darwin

```
FAIL: test_platform_tag (okonomiyaki.platforms.tests.test_pep425.TestPEP425)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/private/tmp/nix-build-python3.10-okonomiyaki-1.3.2.drv-0/source/okonomiyaki/platforms/tests/test_pep425.py", line 70, in test_platform_tag
    self.assertEqual(platform_tag, self.tag.platform)
AssertionError: 'macosx_10_16_x86_64' != 'macosx_13_0_x86_64'
- macosx_10_16_x86_64
?          ---
+ macosx_13_0_x86_64
?         ++
======================================================================
FAIL: test_platform_tag_default (okonomiyaki.platforms.tests.test_pep425.TestPEP425)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/private/tmp/nix-build-python3.10-okonomiyaki-1.3.2.drv-0/source/okonomiyaki/platforms/tests/test_pep425.py", line 77, in test_platform_tag_default
    self.assertEqual(platform_tag, self.tag.platform)
AssertionError: 'macosx_10_16_x86_64' != 'macosx_13_0_x86_64'
- macosx_10_16_x86_64
?          ---
+ macosx_13_0_x86_64
?         ++
```
