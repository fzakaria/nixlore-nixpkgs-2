From: "astatide" <astatide@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux-config-5.15.12 does not build
Date: Wed, 05 Jan 2022 17:48:53 +0000
Message-ID: <153493.c1005942159@nixpkgs.nixlore.dev>
In-Reply-To: <153493@nixpkgs.nixlore.dev>
References: <153493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/153493#issuecomment-1005942159
X-GitHub-Login: astatide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are you running this on an AMD machine?  I'm running into this same issue with _any_ kernel on my Ryzen desktop.  It seems that it's trying to set these config variables (as they're required and have no dependency on vendor, despite being a vendor extension) and... my best guess about the "error: unused option" is that it's chokes when the variable is provided by the nix specific configuration settings but ignored by the actual build process.  I'm not proficient enough at how the kernel is built in nixos to be able to properly verify it, but the derivation for the kernel has X86_SGX and X86_SGX_KVM in the common config options regardless of vendor.

My laptop, which runs an Intel CPU, has zero problem with this.
