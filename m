From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvme-cli: add libuuid input
Date: Fri, 19 Feb 2021 07:51:05 +0000
Message-ID: <113660.rc578989257@nixpkgs.nixlore.dev>
In-Reply-To: <113660.patch.db9ddab5bb28@nixpkgs.nixlore.dev>
References: <113660@nixpkgs.nixlore.dev> <113660.patch.db9ddab5bb28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113660#discussion_r578989257
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nvme-cli/default.nix b/pkgs/os-specific/linux/nvme-cli/default.nix
> @@ -11,7 +11,7 @@ stdenv.mkDerivation rec {
>      sha256 = "1d538kp841bjh8h8d9q7inqz56rdcwb3m78zfx8607ddykv7wcqb";
>    };
>  
> -  nativeBuildInputs = [ pkg-config ];
> +  nativeBuildInputs = [ pkg-config libuuid ];

```suggestion
  nativeBuildInputs = [ pkg-config ];
  
  buildInputs = [ libuuid ];
```

otherwise it won't work when cross compiling.
