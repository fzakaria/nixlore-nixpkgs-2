From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minica: use buildGoModule
Date: Sun, 12 Jun 2022 16:16:52 +0000
Message-ID: <177408.rc895202442@nixpkgs.nixlore.dev>
In-Reply-To: <177408.rc895193398@nixpkgs.nixlore.dev>
References: <177408@nixpkgs.nixlore.dev> <177408.rc895193398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177408#discussion_r895202442
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/minica/default.nix b/pkgs/tools/security/minica/default.nix
> @@ -1,33 +1,32 @@
> [...]
> -    sha256 = "18518wp3dcjhf3mdkg5iwxqr3326n6jwcnqhyibphnb2a58ap7ny";
> +    sha256 = "sha256-3p6rUFFiWXhX9BBbxqWxRoyRceexvNnqcFCyNi5HoaA=";
>    };
>  
> -  ldflags = [
> -    "-X main.BuildVersion=${version}"
> -  ];
> +  vendorSha256 = "sha256-pQpattmS9VmO3ZIQUFn66az8GSmB4IvYhTTCFn6SUmo=";

When the source repository already has a `vendor` directory (i.e. dependencies are already bundled), then it should be set to `null`. If not, we pull dependencies as an input and calculate their SHA.
