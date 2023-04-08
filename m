From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.sphinx-intl init at 2.1.0 and transifex-cli: init at 1.6.7
Date: Sat, 08 Apr 2023 17:31:37 +0000
Message-ID: <225312.rc1161137842@nixpkgs.nixlore.dev>
In-Reply-To: <225312.patch.9bc44ccfd766@nixpkgs.nixlore.dev>
References: <225312@nixpkgs.nixlore.dev> <225312.patch.9bc44ccfd766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225312#discussion_r1161137842
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/transifex-cli/default.nix b/pkgs/applications/misc/transifex-cli/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +    sha256 = "sha256-5166P44HSRKQ0pCh1BCPd1ZUryh/IBDumcnLYA+CSBY=";
> +  };
> +
> +  vendorSha256 = "sha256-rcimaHr3fFeHSjZXw1w23cKISCT+9t8SgtPnY/uYGAU=";
> +
> +  # https://github.com/transifex/cli/issues/170
> +  ldflags = [
> +    "-X 'github.com/transifex/cli/internal/txlib.Version=${version}'"

```suggestion
    "-s" "-w" "-X 'github.com/transifex/cli/internal/txlib.Version=${version}'"
```
