From: "alexshpilkin" <alexshpilkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: 251.8 -> 252.1
Date: Wed, 14 Dec 2022 14:19:20 +0000
Message-ID: <201558.c1351477601@nixpkgs.nixlore.dev>
In-Reply-To: <201558@nixpkgs.nixlore.dev>
References: <201558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201558#issuecomment-1351477601
X-GitHub-Login: alexshpilkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@flokli Given the patch eliminates the one code piece of code that can print the “Error getting loaded image path” message, it should :)

But the failure I saw looked different—there was no message, just a hung machine with a blank screen (at least when there are no other boot options). There’s a [report][1] of such a message on ASUS firmware in the original issue, though.

I’m also not sure why it should affect VMs—surely those don’t use the host UEFI implementation? Maybe whatever UEFI firmware UTM uses is independently defective in not providing the [device path to text protocol][2]? (Apparently UTM is based off QEMU, and people usually run [OVMF][3] on QEMU... I’ve no idea, and I don’t have an sd-boot NixOS VM image handy that I can quickly try on stock QEMU.)

[1]: https://github.com/systemd/systemd/issues/25363#issuecomment-1316231596
[2]: https://uefi.org/specs/UEFI/2.10/10_Protocols_Device_Path_Protocol.html#device-path-to-text-protocol
[3]: https://www.linux-kvm.org/page/OVMF
