From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform.withPlugins: load providers from libexec
Date: Thu, 20 Jan 2022 18:16:27 +0000
Message-ID: <155477.rc789035153@nixpkgs.nixlore.dev>
In-Reply-To: <155477.rc788087080@nixpkgs.nixlore.dev>
References: <155477@nixpkgs.nixlore.dev> <155477.rc788087080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155477#discussion_r789035153
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/terraform-providers/default.nix b/pkgs/applications/networking/cluster/terraform-providers/default.nix
> @@ -53,7 +61,10 @@ let
>        # mkisofs needed to create ISOs holding cloud-init data,
>        # and wrapped to terraform via deecb4c1aab780047d79978c636eeb879dd68630
>        libvirt = automated-providers.libvirt.overrideAttrs (_: { propagatedBuildInputs = [ cdrtools ]; });
> -      teleport = callPackage ./teleport { };
> +      teleport = automated-providers.teleport.overrideAttrs (_: {
> +        sourceRoot = "source/terraform";
> +        checkInputs = [ teleport ];

I wonder why it's there then. I will check with upstream to see if the provider needs to be wrapped.
