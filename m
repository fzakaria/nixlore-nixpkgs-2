From: "danth" <danth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add flashrom to fwupd in order to support StarBook Mk V
Date: Sun, 09 Jan 2022 10:20:42 +0000
Message-ID: <153238.c1008269674@nixpkgs.nixlore.dev>
In-Reply-To: <153238@nixpkgs.nixlore.dev>
References: <153238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/153238#issuecomment-1008269674
X-GitHub-Login: danth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Star Labs firmware updates also require the `flashrom` plugin to be enabled:

https://github.com/NixOS/nixpkgs/blob/a2a0d71f35bae0e8675d602115cdcaeb9ea621cd/pkgs/os-specific/linux/firmware/fwupd/default.nix#L72-L75

I have successfully built fwupd locally, with the plugin, and using Star Labs' fork of both [flashrom](https://github.com/StarLabsLtd/flashrom) and [fwupd](https://github.com/StarLabsLtd/fwupd), although not on the most recent commit. This was able to update Coreboot successfully. The embedded controller update failed and led to NixOS being unable to boot (more information in [this comment](https://github.com/StarLabsLtd/firmware/issues/24#issuecomment-1007948816)).
