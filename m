From: "kim0" <kim0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-boot: nixos-rebuild switch fails with non-zero exit status
Date: Sat, 23 Apr 2022 14:08:37 +0000
Message-ID: <169693.c1107477913@nixpkgs.nixlore.dev>
In-Reply-To: <169693@nixpkgs.nixlore.dev>
References: <169693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169693#issuecomment-1107477913
X-GitHub-Login: kim0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just hit this, trying to run nightly on qemu on apple M1 system. Afaict, this function is parsing the binary looking for a string like `218 ####` where it parses the 218 as a version. No such string `####` exists in efi file indeed.
https://github.com/systemd/systemd/blob/main/src/boot/bootctl.c#L360
No idea why this string doesn't exist though!
