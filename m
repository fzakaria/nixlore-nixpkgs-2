From: "kevingriffin" <kevingriffin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pyscard: Fix build on Darwin
Date: Sun, 05 Jul 2020 04:36:22 +0000
Message-ID: <91717.rc449833245@nixpkgs.nixlore.dev>
In-Reply-To: <91717.rc447190062@nixpkgs.nixlore.dev>
References: <91717@nixpkgs.nixlore.dev> <91717.rc447190062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91717#discussion_r449833245
X-GitHub-Login: kevingriffin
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

I agree with that. I'll make a pull request and propose the change.
