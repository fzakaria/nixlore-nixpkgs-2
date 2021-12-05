From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python39Packages.pyautogui: init at 0.9.53
Date: Sun, 05 Dec 2021 14:39:02 +0000
Message-ID: <142698.rc762571281@nixpkgs.nixlore.dev>
In-Reply-To: <142698.patch.ee9be8a41665@nixpkgs.nixlore.dev>
References: <142698@nixpkgs.nixlore.dev> <142698.patch.ee9be8a41665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142698#discussion_r762571281
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mouseinfo/fix-xlib-version.patch b/pkgs/development/python-modules/mouseinfo/fix-xlib-version.patch
> @@ -0,0 +1,14 @@
> [...]
> +     # NOTE: Update the python_version info for Pillow as Pillow supports later versions of Python.
> +     install_requires=['rubicon-objc;platform_system=="Darwin"',
> +-                      'python3-Xlib;platform_system=="Linux" and python_version>="3.0"',
> +-                      'Xlib;platform_system=="Linux" and python_version<"3.0"',
> ++                      'python-Xlib;platform_system=="Linux"',
> +                       'pyperclip',
> +                       'Pillow >= 6.2.1; python_version == "3.8"',
> +                       'Pillow >= 5.2.0; python_version == "3.7"',

You still need to patch `setup.py` here to remove those `python_version` checks for Pillow, otherwise this package fails in any version to build that is not Python 3.9+.

Here is the fail log for `python38Packages.mouseinfo`: http://ix.io/3GYO

Example here (not 100% correctly since the patch is missing some entries from the original file):
```suggestion
                       'Pillow',
```
