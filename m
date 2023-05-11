From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Remove KVM assumption
Date: Thu, 11 May 2023 16:03:36 +0000
Message-ID: <229361.rc1191401945@nixpkgs.nixlore.dev>
In-Reply-To: <229361.patch.6ff08ceaaf59@nixpkgs.nixlore.dev>
References: <229361@nixpkgs.nixlore.dev> <229361.patch.6ff08ceaaf59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229361#discussion_r1191401945
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/vm/default.nix b/pkgs/build-support/vm/default.nix
> @@ -322,7 +322,6 @@ rec {
>       that allows you to boot into the VM and debug it interactively. */
>  
>    runInLinuxVM = drv: lib.overrideDerivation drv ({ memSize ? 512, QEMU_OPTS ? "", args, builder, ... }: {
> -    requiredSystemFeatures = [ "kvm" ];

I would be supportive of a change that makes KVM optional but still informs the remote build scheduling correctly. Such an attribute would have to be implemented in nix itself.
 - https://github.com/NixOS/nix/issues/8316

Note that this line of code mostly affects fairly simple VM-based builds, such as some builders that create an image with a filesystem on it. It does not affect the NixOS VM tests.
