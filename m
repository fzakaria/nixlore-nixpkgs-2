From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] brev-cli: init at 0.6.95
Date: Sun, 21 Aug 2022 16:33:25 +0000
Message-ID: <187744.rc950871028@nixpkgs.nixlore.dev>
In-Reply-To: <187744.patch.ff3ff2d667b5@nixpkgs.nixlore.dev>
References: <187744@nixpkgs.nixlore.dev> <187744.patch.ff3ff2d667b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187744#discussion_r950871028
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/misc/brev-cli/default.nix b/pkgs/development/misc/brev-cli/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  vendorSha256 = "sha256-5P9oodntXn7RMpjKLoCXlnEZeW4/W0hfYPt7I3hjvGw=";
> +
> +  CGO_ENABLED = 0;
> +  subPackages = [ "." ];
> +
> +  ldflags = [
> +    "-X github.com/brevdev/brev-cli/pkg/cmd/version.Version=${src.rev}"

```suggestion
    "-s"
    "-w"
    "-X github.com/brevdev/brev-cli/pkg/cmd/version.Version=${src.rev}"
```
