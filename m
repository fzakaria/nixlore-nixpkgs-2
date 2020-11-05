From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] python3Packages.pyobjc: Reinit
Date: Thu, 05 Nov 2020 06:03:17 +0000
Message-ID: <102306.rc517810221@nixpkgs.nixlore.dev>
In-Reply-To: <102306.patch.f8c263cc358f@nixpkgs.nixlore.dev>
References: <102306@nixpkgs.nixlore.dev> <102306.patch.f8c263cc358f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102306#discussion_r517810221
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyobjc-framework-Cocoa/tests.patch b/pkgs/development/python-modules/pyobjc-framework-Cocoa/tests.patch
> @@ -0,0 +1,166 @@
> [...]
> ++++ b/PyObjCTest/test_cffilesecurity.py
> +@@ -21,16 +21,6 @@ class TestCFFileSecurity(TestCase):
> +     def testConstants(self):
> +         self.fail("kCFFileSecurityRemoveACL")
> +
> +-    @min_os_level("10.8")
> +-    @expectedFailure
> +-    def testConstants10_8(self):

Also here I would rather ignore the tests with pytestCheckHook as a whole rather than patching, because patching causes too much maintenance overhead.
