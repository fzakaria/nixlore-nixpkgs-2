From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bacnet-stack: init at 1.0.0
Date: Tue, 22 Sep 2020 16:31:16 +0000
Message-ID: <96872.rc492875777@nixpkgs.nixlore.dev>
In-Reply-To: <96872.patch.c186a9d59f55@nixpkgs.nixlore.dev>
References: <96872@nixpkgs.nixlore.dev> <96872.patch.c186a9d59f55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96872#discussion_r492875777
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/bacnet-stack/default.nix b/pkgs/tools/networking/bacnet-stack/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    sha256 = "078p7qsy9v6fl7pzwgcr72pgjqxfxmfxyqajih2zqlb5g5sf88vh";
> +  };
> +
> +  hardeningDisable = [ "all" ];
> +
> +  buildPhase = ''
> +    make BUILD=debug BACNET_PORT=linux BACDL_DEFINE=-DBACDL_BIP=1 BACNET_DEFINES=" -DPRINT_ENABLED=1 -DBACFILE -DBACAPP_ALL -DBACNET_PROPERTY_LISTS"
> +  '';

this looks like a good candidate for `makeFlags`, but i couldn't get it to build after
