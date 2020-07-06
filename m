From: "kevingriffin" <kevingriffin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pyscard: Fix build on Darwin
Date: Mon, 06 Jul 2020 10:57:16 +0000
Message-ID: <91717.rc450143878@nixpkgs.nixlore.dev>
In-Reply-To: <91717.rc447190062@nixpkgs.nixlore.dev>
References: <91717@nixpkgs.nixlore.dev> <91717.rc447190062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91717#discussion_r450143878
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

This has been fixed in https://github.com/LudovicRousseau/pyscard/pull/96

I'm not too familiar with the Python ecosystem, but my sense in this will take a release to get in. Would it make sense to ship this patch for nixpkgs to get to 1.9.9, and then drop it when it proves no longer necessary in the next release?
