From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/systemd-boot: Add support for an XBOOTLDR partition
Date: Mon, 22 Jan 2024 21:03:31 +0000
Message-ID: <260241.c1904812829@nixpkgs.nixlore.dev>
In-Reply-To: <260241@nixpkgs.nixlore.dev>
References: <260241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260241#issuecomment-1904812829
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm really quite opposed to the changes to the qemu-vm.nix module and I also believe they are not needed.

> I also think anyone should be able to quickly catch on what's happening if they understand the rest of the code.

I do not feel that way. I've read and changed the qemu-vm.nix code many times and its convoluted and confusingly mixes concepts all the time. It is extremely hard to change and even harder to change without breaking things. I feel like your change would pile on to this and make the issue worse.

Additionally, XBOOTLDR is generally not very useful for VMs because you typically can just make the ESP as large as you need in a virtual image. The only real value then lies in testing. However, I don't want to treat qemu-vm as the kitchen sink where we implement all sorts of testing features.

Instead of changing qemu-vm.nix, you should do:

- Create the image with an XBOOTLDR partition in the test that requires it by directly calling make-disk-image 
- Tell the test driver to use this image instead by pointing NIX_DISK_IMAGE to your image. You can find an example of how this works here: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests/appliance-repart-image.nix#L100

You could put this in a fixture so that it can be reused by others if that's a concern.
