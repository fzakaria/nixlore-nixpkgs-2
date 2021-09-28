From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Qemu restoration
Date: Tue, 28 Sep 2021 20:41:52 +0000
Message-ID: <127933.rc717947986@nixpkgs.nixlore.dev>
In-Reply-To: <127933.patch.b29c2f97c37f@nixpkgs.nixlore.dev>
References: <127933@nixpkgs.nixlore.dev> <127933.patch.b29c2f97c37f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127933#discussion_r717947986
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
> @@ -367,8 +411,78 @@ in
> [...]
> +      description =
> +        ''
> +          When using the SLiRP user networking (default), this option allows to
> +          forward ports to/from the host/guest.
> +
> +          <warning><para>
> +            If the NixOS firewall on the virtual machine is enabled, you also
> +            have to open the guest ports to enable the traffic between host and

could we not open the same firewall ports ourselves using a gatekeeping option that some modules have, i.e. `openPorts`?
