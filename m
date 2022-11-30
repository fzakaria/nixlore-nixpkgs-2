From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rke: init at 1.4.1
Date: Wed, 30 Nov 2022 14:04:31 +0000
Message-ID: <203712.rc1036010123@nixpkgs.nixlore.dev>
In-Reply-To: <203712.patch.1beb3948ae2b@nixpkgs.nixlore.dev>
References: <203712@nixpkgs.nixlore.dev> <203712.patch.1beb3948ae2b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203712#discussion_r1036010123
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/rke/default.nix b/pkgs/applications/networking/cluster/rke/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    owner = "rancher";
> +    repo = pname;
> +    rev = "v${version}";
> +    hash = "sha256-H5T7Hr6/YL93lbCLOxfQ+Kmv3C+FS074418mHhBV3Bs=";
> +  };
> +
> +  vendorHash = "sha256-zV1lrJhzrUAcEk6jYLCFrHcYw3CZart46qXErCTjZyQ=";
> +

this will exclude the `codegen` binary
```suggestion

  subPackages = [ "." ];

```
