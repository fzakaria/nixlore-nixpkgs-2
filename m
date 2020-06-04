From: "Aver1y" <Aver1y@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openssh is broken on pkgsMusl
Date: Thu, 04 Jun 2020 02:03:26 +0000
Message-ID: <89246.c638556586@nixpkgs.nixlore.dev>
In-Reply-To: <89246@nixpkgs.nixlore.dev>
References: <89246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89246#issuecomment-638556586
X-GitHub-Login: Aver1y
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe #88692 should change the error message, but not fix the problem. Now the trace should go like hidapi -> systemd, instead of hidapi -> libusb -> systemd. I don't really know where the infinite recursion comes from as that doesn't happen with nixos-19.09, however even if that didn't happen it wouldn't matter because systemd doesn't work with musl. If you want to fix this you'd have to look into getting the systemd dependency out of the hidapi nix expression. I'm not really sure why it's there in the first place, glancing at the hidapi [README](https://github.com/libusb/hidapi#linux), it seems like it depends on udev, which depends on util-linux which depends on systemd, but not on systemd directly and util-linux can be build without systemd. The utillinux nix expression already accounts for that possibility, you'd just have to make it actually do that for pkgsMusl. You could take the libusb nix expression as a template on how to achieve this.

*Disclaimer: I have virtually no experience with these low-level things, so I may be wrong.*
