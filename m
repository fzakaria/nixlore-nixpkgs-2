From: "dbirks" <dbirks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] copilot-cli: init at 0.6.0
Date: Tue, 24 Nov 2020 04:39:46 +0000
Message-ID: <103255.rc529197885@nixpkgs.nixlore.dev>
In-Reply-To: <103255.rc525623169@nixpkgs.nixlore.dev>
References: <103255@nixpkgs.nixlore.dev> <103255.rc525623169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103255#discussion_r529197885
X-GitHub-Login: dbirks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/copilot-cli/default.nix b/pkgs/tools/admin/copilot-cli/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +    sha256 = "1r84sim4fy58sdkpi47a8k7zx9ybxi84bdsa0kdb60ir4dig2ga6";
> +  };
> +
> +  vendorSha256 = "1px4z747bnv1igxq6y4hvnfnn9y3r6hnb0q2sfk21mg8w0aj249c";
> +
> +  buildPhase = ''
> +    make VERSION=${src.rev} compile-local
> +  '';

Thanks, I tried this out, but I'm getting a strange error when building with nixpkgs-review:
```
error: pkgs/tools/admin/copilot-cli/default.nix: No such file or directory
```
This might not be related, but it got me thinking... is `makeFlags` maybe only part of `mkDerivation`, and not `buildGoModule`?
