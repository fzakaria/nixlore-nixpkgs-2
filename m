From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] metal-cli: 0.7.3 -> 0.7.4
Date: Wed, 20 Apr 2022 14:06:47 +0000
Message-ID: <169087.rc854180478@nixpkgs.nixlore.dev>
In-Reply-To: <169087.patch.e148dfe8b866@nixpkgs.nixlore.dev>
References: <169087@nixpkgs.nixlore.dev> <169087.patch.e148dfe8b866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169087#discussion_r854180478
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/metal-cli/default.nix b/pkgs/development/tools/metal-cli/default.nix
> @@ -2,22 +2,29 @@
> [...]
>  
> -  vendorSha256 = "sha256-F8d5i9jvjY11Pv6w0ZXI3jr0Wix++B/w9oRTuJGpQfE=";
> +  # Tests aren't worth running (Few & irrelevant)
>  
> -  doCheck = false;
> +  doInstallCheck = true;
> +  installCheckPhase = ''
> +      $out/bin/metal --version | grep ${version} > /dev/null

```suggestion
      $out/bin/metal --version | grep "${version}"
```

Keep the output or use `-q` rather than `> /dev/null`
