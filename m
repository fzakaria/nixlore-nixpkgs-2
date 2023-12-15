From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] packages-config.nix: ignore haskellPackages.hs-mesos
Date: Fri, 15 Dec 2023 10:21:06 +0000
Message-ID: <158656.rc1427806641@nixpkgs.nixlore.dev>
In-Reply-To: <158656.rc1417760594@nixpkgs.nixlore.dev>
References: <158656@nixpkgs.nixlore.dev> <158656.rc1417760594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158656#discussion_r1427806641
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/packages-config.nix b/pkgs/top-level/packages-config.nix
> @@ -31,6 +30,15 @@
> [...]
>  
> +    haskellPackages = super.haskellPackages // {
> +      # mesos, which this depends on, has been removed from nixpkgs. We are keeping
> +      # the error message for now, so users will get an error message they can make
> +      # sense of, but need to work around it here.
> +      # TODO(@sternenseemann): remove this after branch-off of 22.05, along with the
> +      # override in configuration-nix.nix
> +      hs-mesos = null;

Yes.
