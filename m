From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/podman-dnsname: init
Date: Fri, 28 May 2021 09:59:53 +0000
Message-ID: <124589.rc641428297@nixpkgs.nixlore.dev>
In-Reply-To: <124589.r671126820@nixpkgs.nixlore.dev>
References: <124589@nixpkgs.nixlore.dev> <124589.r671126820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124589#discussion_r641428297
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/cni/plugins/dnsname.nix b/pkgs/applications/networking/cluster/cni/plugins/dnsname.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  vendorSha256 = null;
> +
> +  doCheck = false;
> +
> +  nativeBuildInputs = [ makeWrapper ];
> +  postInstall = ''
> +    wrapProgram $out/bin/dnsname --prefix PATH : ${lib.makeBinPath [ dnsmasq ]}

The [docs](https://github.com/containers/dnsname/blob/master/README_PODMAN.md) suggest a system-wide installation, but a wrapper proves to be sufficient.
A system-wide installation would result in more complicated config and a risk of collisions.
