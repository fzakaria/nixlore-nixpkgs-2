From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: thunderbird@78: enable smartcard gpg support
Date: Sat, 26 Sep 2020 14:18:26 +0000
Message-ID: <98765.c699501383@nixpkgs.nixlore.dev>
In-Reply-To: <98765@nixpkgs.nixlore.dev>
References: <98765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98765#issuecomment-699501383
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You need to download and install GnuPG yourself. In addition, you must ensure the GPGME C library is installed in a corresponding version. You must ensure that Thunderbird 78 can find GPGME in the system library search path.

If I get it right, you can test it without rebuilding anything by:
```bash
env LD_LIBRARY_PATH="$(nix-build -QA nixos.gpgme.out)/lib" PATH="$(nix-build -QA nixos.gnupg)/bin:$PATH" thunderbird
```
(you still need to do the other steps from the wiki post)
