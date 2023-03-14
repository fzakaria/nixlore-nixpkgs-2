From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-unstable: console.font reset to default font at end of boot
Date: Tue, 14 Mar 2023 19:05:45 +0000
Message-ID: <219239.c1468678007@nixpkgs.nixlore.dev>
In-Reply-To: <219239@nixpkgs.nixlore.dev>
References: <219239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/219239#issuecomment-1468678007
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I realise that you have marked this case as completed, but perhaps, this could be useful for somebody in the future.

Just to add more info to this thread so that it exists somewhere, I actually had to also add `boot.kernelParams = [ "i915.fastboot=1" ];` to my config to consistently avoid it, because my computer was still too fast and sometimes the vconsole-setup udev hook beat i915 in the init race and left me with a broken font until initrd pivoted to system root and the hook ran again
