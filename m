From: "drishal" <drishal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Installation Iso dropping into grub prompt on boot
Date: Fri, 21 May 2021 04:05:41 +0000
Message-ID: <123376.c845637371@nixpkgs.nixlore.dev>
In-Reply-To: <123376@nixpkgs.nixlore.dev>
References: <123376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123376#issuecomment-845637371
X-GitHub-Login: drishal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I also have this problem on my Lenovo ThinkPad T420. The bug seems to come from GRUB 2.06-rc1, as replacing it with 2.04 on the same ISO fixes the problem. I investigated a bit a while ago and [filed a bug](https://savannah.gnu.org/bugs/index.php?60565), but it doesn't seem to have gotten any attention yet.
> 
> EDIT: @drishal, how did you manage to boot exactly?

for booting:
1. I booted using the nixos unstable iso
2. it boots right to the grub prompt
3. found that my usb was `hd0` using `ls`
Entered the following commands
`set root=(hd0)`
 `chainloader  /EFI/boot/bootx64.efi`
`boot`
(note: dont use the `msdos` one listed by `ls`  it will cause issues)
