From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lanzaboote-stub: init at 0.3.0
Date: Fri, 27 Oct 2023 03:27:14 +0000
Message-ID: <231951.rc1374033800@nixpkgs.nixlore.dev>
In-Reply-To: <231951.rc1371765044@nixpkgs.nixlore.dev>
References: <231951@nixpkgs.nixlore.dev> <231951.rc1371765044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231951#discussion_r1374033800
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/examples.nix b/lib/systems/examples.nix
> @@ -297,6 +297,19 @@ rec {
>      platform = {};
>    };
>  
> +  #
> +  # UEFI
> +  #
> +
> +  # FIXME: this system double data may be disputed.

kexec passes whatever you ask it to pass.

you can even build an entire custom initrd for the second kernel, on the fly, at runtime.

if you're using a tpm you should probably think carefully about your threat model and why you think you need it.  [TPMs do not protect against evil maid attacks](https://www.errno.fr/BypassingBitlocker.html).

My personal favorite is the [TPM Genie](https://github.com/nccgroup/TPMGenie/raw/master/docs/pics/i2c_interposer_block_diag.png)

> TPM Genie is also able to man-in-the-middle PCR Extend operations, yielding the ability to undermine most of the stated purposes of a TPM: measured boot, remote attestation, and sealed storage.
