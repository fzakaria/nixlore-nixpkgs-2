From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pyscard: Fix build on Darwin
Date: Mon, 29 Jun 2020 19:05:32 +0000
Message-ID: <91717.rc447190062@nixpkgs.nixlore.dev>
In-Reply-To: <91717.patch.d0c641eaacca@nixpkgs.nixlore.dev>
References: <91717@nixpkgs.nixlore.dev> <91717.patch.d0c641eaacca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91717#discussion_r447190062
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyscard/ignore-macos-bug.patch b/pkgs/development/python-modules/pyscard/ignore-macos-bug.patch
> @@ -1,19 +1,18 @@
> [...]
> +-            version = version.split('-')[1]  # '10.14'
> +-            major, minor = map(int, version.split('.'))  # (10, 14)
> +-            if major == 10 and minor < 13:
> +-                expected = "Unkown error: 0x00000001"
> +-
>  -        self.assertEqual(res, expected)
>  +        macos_bug_expected = "Unkown error: 0x00000001"
>  +        self.assertIn(res, [expected, macos_bug_expected])

Looks good. Should we just propose this change upstream?
