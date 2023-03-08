From: "hadilq" <hadilq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Segmentation fault running Android emulator provided by androidenv.composeAndroidPackages
Date: Wed, 08 Mar 2023 16:33:28 +0000
Message-ID: <219745.c1460466117@nixpkgs.nixlore.dev>
In-Reply-To: <219745@nixpkgs.nixlore.dev>
References: <219745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/219745#issuecomment-1460466117
X-GitHub-Login: hadilq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This error

```
Available platform plugins are: xcb.
 ((null):0, (null))
INFO    | Fatal: This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

Available platform plugins are: xcb.
 ((null):0, (null))

Aborted (core dumped)
```
reminds me that I already had a similar problem! I'm not sure how did I solve it in the end, but did you try to enable `libvirtd`? Based on  https://nixos.wiki/wiki/Libvirt you need to add

```
virtualisation.libvirtd.enable = true;
```
in the `configuration.nix` file of NixOS. Then add your user to `libvirtd` group.
