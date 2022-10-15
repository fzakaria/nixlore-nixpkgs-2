From: "anoadragon453" <anoadragon453@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dendrite: only include binaries meant for public use (exclude demos)
Date: Sat, 15 Oct 2022 12:43:46 +0000
Message-ID: <195464.rc996301756@nixpkgs.nixlore.dev>
In-Reply-To: <195464.patch.fac8273a4a29@nixpkgs.nixlore.dev>
References: <195464@nixpkgs.nixlore.dev> <195464.patch.fac8273a4a29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195464#discussion_r996301756
X-GitHub-Login: anoadragon453
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/dendrite/default.nix b/pkgs/servers/dendrite/default.nix
> @@ -14,6 +14,27 @@ buildGoModule rec {
>  
>    vendorSha256 = "sha256-sd2frDxtMd0YUVCCQGaNYU7KopZQC1Ld5OHnjttTrgA=";
>  
> +  subPackages = [
> +    # The server as a monolith: https://github.com/matrix-org/dendrite/blob/main/docs/installation/5_install_monolith.md
> +    "cmd/dendrite-monolith-server"
> +    # The server as a polylith: https://github.com/matrix-org/dendrite/blob/main/docs/installation/6_install_polylith.md
> +    "cmd/dendrite-polylith-multi"

You may wish to link to the docs website instead of the raw markdown:

* https://matrix-org.github.io/dendrite/installation/install/monolith
* https://matrix-org.github.io/dendrite/installation/install/polylith
