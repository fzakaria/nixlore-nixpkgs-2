From: "ius" <ius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Setting environment variables during bootctl setup
Date: Sun, 17 Oct 2021 14:18:02 +0000
Message-ID: <141715.c945133260@nixpkgs.nixlore.dev>
In-Reply-To: <141715@nixpkgs.nixlore.dev>
References: <141715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141715#issuecomment-945133260
X-GitHub-Login: ius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can't override it like that (I think), because it's not a configuration option and the original module will define it.

You could copy the `systemd-boot` module, import it in your `configuration.nix` and then add `disabledModules = [ "system/boot/loader/systemd-boot/systemd-boot.nix" ];` to it - then edit to introduce a wrapper setting the environment variable.

I don't think this is a bug: systemd-boot is an EFI bootloader, which generally requires GPT if whatever you're using sticks to the specs.

As for a more practical solution to your problem: if it's not formatted GPT, I assume you're using MBR for whatever reason? Have you considered formatting using a hybrid GPT/MBR (use `gptfdisk`)? That way, `bootctl install` should work as-is.
