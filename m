From: "yrd" <yrd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] playwright: init at 1.22.0
Date: Thu, 21 Jul 2022 05:38:18 +0000
Message-ID: <171577.rc926269969@nixpkgs.nixlore.dev>
In-Reply-To: <171577.patch.cd562ab86264@nixpkgs.nixlore.dev>
References: <171577@nixpkgs.nixlore.dev> <171577.patch.cd562ab86264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171577#discussion_r926269969
X-GitHub-Login: yrd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/playwright/driver.nix b/pkgs/development/python-modules/playwright/driver.nix
> @@ -0,0 +1,32 @@
> [...]
> +    aarch64-darwin = "mac-arm64";
> +  };
> +  sha256 = selectSystem {
> +    x86_64-linux = "sha256-RyTYrIBMIFuIfr/WRH+qXf3DcQvEDLBePD1PeKzY93c=";
> +    aarch64-linux = "sha256-u5OtIVygcVQALqxWO/bEhf7jaGC6PtY/1sqrb5GH/kM=";
> +    x86_64-darwin = "sha256-KTg4nt/MZL7PzBCsU0Y9Pq9j2QEbG3iOdhWdC66romQ=";
> +    aarch64-darwin = "sha256-xdrWn+fZC0QbUe3uCqWErtTaSKWOIwp+0zLLSFXnA/A=";
> +  };

Is there a reason that the driver is in its own file? I find it a bit weird to have a `playwrightVersion` option here but use hardcoded SHA256s anyway. What would you think about moving this (or the entire driver) into `default.nix`?
