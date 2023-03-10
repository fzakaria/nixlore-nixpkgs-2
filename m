From: "software-artificer" <software-artificer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mdadm is unconditionally installed, even when the boot.initrd.services.swraid.enable is set to false
Date: Fri, 10 Mar 2023 01:15:54 +0000
Message-ID: <215642.c1463064114@nixpkgs.nixlore.dev>
In-Reply-To: <215642@nixpkgs.nixlore.dev>
References: <215642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/215642#issuecomment-1463064114
X-GitHub-Login: software-artificer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have been looking into this a bit more and testing a few things and I think there are two things that can be practically done in order to avoid breaking changes:

- either we make `boot.initrd.services.swraid.enable` set to true by default and add the `mkIf` as I proposed above;
- or we create a new flag `boot.initrd.services.swraid.disable` which can conflict with `enable` and get rid of these packages from the system package set.

What do you think @dasJ @Majiir?
