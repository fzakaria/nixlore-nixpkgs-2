From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dae: init at 0.1.5
Date: Sun, 02 Apr 2023 11:41:52 +0000
Message-ID: <223389.rc1155294967@nixpkgs.nixlore.dev>
In-Reply-To: <223389.patch.405977f9064a@nixpkgs.nixlore.dev>
References: <223389@nixpkgs.nixlore.dev> <223389.patch.405977f9064a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223389#discussion_r1155294967
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/dae/default.nix b/pkgs/tools/networking/dae/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +    fetchSubmodules = true;
> +  };
> +
> +  vendorHash = "sha256-vxHufE3538l6zIcozFcrNhl+2sG1PtzkVxC0NyL3WMU=";
> +
> +  proxyVendor = true;
> +
> +  GOFLAGS = "-buildvcs=false";

`GOFLAGS` is shadowed by https://github.com/NixOS/nixpkgs/blob/a5aeb5016dec640058180411033f3c6409153646/pkgs/build-support/go/module.nix#L176
So it wasn't needed in the first place?
