From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pyqt6: init
Date: Mon, 06 Jun 2022 17:16:23 +0000
Message-ID: <175510.rc890362664@nixpkgs.nixlore.dev>
In-Reply-To: <175510.rc890281855@nixpkgs.nixlore.dev>
References: <175510@nixpkgs.nixlore.dev> <175510.rc890281855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175510#discussion_r890362664
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyqt/pyqt6-fix-find-dbus-python.patch b/pkgs/development/python-modules/pyqt/pyqt6-fix-find-dbus-python.patch
> @@ -0,0 +1,26 @@
> [...]
> +--- a/project.py
> ++++ b/project.py
> +@@ -248,7 +248,7 @@ del find_qt
> +         dbus_lib_dirs = []
> +         dbus_libs = []
> +
> +-        args = ['pkg-config', '--cflags-only-I', '--libs dbus-1']
> ++        args = ['pkg-config', '--cflags-only-I', '--libs', 'dbus-1', 'dbus-python']

I was getting an error about dbus before this patch, and the debus files are present in the final package. I can confirm it works in practice as I got qutebrowser running using this last night here:
https://github.com/nrdxp/nixpkgs/commit/0b766f992046b9c5a0fc24086335979fa99d9e7c

That said, I did this before I switched to `sip-build`, and that has a flag to pass the dbus header directly, so it might be better to switch to just passing it on the cli?
