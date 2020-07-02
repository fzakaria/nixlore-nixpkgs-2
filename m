From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xow: 0.4 -> 0.5
Date: Thu, 02 Jul 2020 00:41:14 +0000
Message-ID: <91403.rc448686634@nixpkgs.nixlore.dev>
In-Reply-To: <91403.rc445249867@nixpkgs.nixlore.dev>
References: <91403@nixpkgs.nixlore.dev> <91403.rc445249867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91403#discussion_r448686634
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/drivers/xow/default.nix b/pkgs/misc/drivers/xow/default.nix
> @@ -20,7 +25,14 @@ stdenv.mkDerivation rec {
>      "MODPDIR=${placeholder ''out''}/lib/modprobe.d"
>      "SYSDDIR=${placeholder ''out''}/lib/systemd/system"

@medusalix That looks good, except I am not sure about the modprobe. For example, `kmod` does not seem to support `/usr/local`: https://git.kernel.org/pub/scm/utils/kernel/kmod/kmod.git/tree/libkmod/libkmod.c?id=f5434cf5fc5b567359e1b9207bbab24c6782cfbd#n65 It would be best to test if it works there first.

**Edit:** Asked on the ML about it: https://lore.kernel.org/linux-modules/b0894a8dd06ccee4326bcd7ff14e1f871bd45080.camel@gmail.com/T/#u
