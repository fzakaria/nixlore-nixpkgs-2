From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform-providers.libvirt: remove separate derivation
Date: Wed, 05 Jan 2022 05:42:09 +0000
Message-ID: <153263.rc778559171@nixpkgs.nixlore.dev>
In-Reply-To: <153263.patch.b81bcfbef671@nixpkgs.nixlore.dev>
References: <153263@nixpkgs.nixlore.dev> <153263.patch.b81bcfbef671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153263#discussion_r778559171
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/terraform-providers/libvirt/default.nix b/pkgs/applications/networking/cluster/terraform-providers/libvirt/default.nix
> @@ -1,56 +0,0 @@
> [...]
> -
> -  nativeBuildInputs = [ pkg-config makeWrapper ];
> -
> -  buildInputs = [ libvirt ];
> -
> -  # mkisofs needed to create ISOs holding cloud-init data,
> -  # and wrapped to terraform via deecb4c1aab780047d79978c636eeb879dd68630
> -  propagatedBuildInputs = [ cdrtools ];

Not really sure what to do with this derivation, propagating `cdrtools` (which seems to be an optional dependency?) is the only thing it is needed for now. 

@Mic92 @zimbatm
