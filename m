From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shaka-packager: init at 2.6.1
Date: Fri, 18 Aug 2023 01:38:05 +0000
Message-ID: <231366.rc1297899641@nixpkgs.nixlore.dev>
In-Reply-To: <231366.patch.6aaaf8a00ce1@nixpkgs.nixlore.dev>
References: <231366@nixpkgs.nixlore.dev> <231366.patch.6aaaf8a00ce1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231366#discussion_r1297899641
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/shaka-packager/default.nix b/pkgs/applications/video/shaka-packager/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +      filename = "packager-linux-arm64";
> +      sha256 = "03bml3zdr541hqk5af18a8jn8nx9y9gd9zwfq22wlihmgizd5vpb";
> +    };
> +    x86_64-darwin = {
> +      filename = "packager-osx-x64";
> +      sha256 = "01mc1ipc2i4z9d83yc8wrwrk37fafi001mml7z5pwvyrkwx6sl3w";
> +    };
> +  }.${system};

```suggestion
  }."${stdenv.hostPlatform.system}"
    or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
```
