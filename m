From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] armcord: init at 3.0.7
Date: Mon, 15 Aug 2022 20:16:03 +0000
Message-ID: <185749.rc946090322@nixpkgs.nixlore.dev>
In-Reply-To: <185749.patch.7768df2d2ad7@nixpkgs.nixlore.dev>
References: <185749@nixpkgs.nixlore.dev> <185749.patch.7768df2d2ad7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185749#discussion_r946090322
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/armcord/default.nix b/pkgs/applications/networking/instant-messengers/armcord/default.nix
> @@ -0,0 +1,130 @@
> [...]
> +      url = "${base}/v${version}/ArmCord_${version}_amd64.deb";
> +      sha256 = x86_64-linux-sha256;
> +    };
> +    aarch64-linux = fetchurl {
> +      url = "${base}/v${version}/ArmCord_${version}_arm64.deb";
> +      sha256 = aarch64-linux-sha256;
> +    };
> +  }.${system};

I think an 'or throw <not supported>' needs to be here. I think due to the way platforms is set it might be ok, but let's be consistent.
