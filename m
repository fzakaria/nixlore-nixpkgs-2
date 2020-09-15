From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Can=E2=80=99t_install_VirtualBox_on_NixOS_20.09?=
Date: Tue, 15 Sep 2020 17:24:03 +0000
Message-ID: <97999.c692858691@nixpkgs.nixlore.dev>
In-Reply-To: <97999@nixpkgs.nixlore.dev>
References: <97999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97999#issuecomment-692858691
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LOL was about to open that issue too, this bug is related to the **5.8 kernel**, as you can see here:

- https://www.virtualbox.org/ticket/19644?cversion=0&cnum_hist=8

Basically we need a version bump from **6.1.10** to **6.1.14**, this should bring the needed patches for this kernel version.

For now as workarround you can use the `pkgs.linuxPackages_5_7` as you `boot.kernelPackages`.


EDIT: Based on the last commit of virtualbox, its not so hard to update it: 

- https://github.com/NixOS/nixpkgs-channels/commit/d5f7c6ed3c3e65ee5f50c4867591ac2bf42d2626

I will see if I can update and test if after work.
