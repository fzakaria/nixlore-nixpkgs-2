From: "yrd" <yrd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] playwright: init at 1.22.0
Date: Wed, 08 Jun 2022 08:07:57 +0000
Message-ID: <171577.rc892050600@nixpkgs.nixlore.dev>
In-Reply-To: <171577.patch.cd562ab86264@nixpkgs.nixlore.dev>
References: <171577@nixpkgs.nixlore.dev> <171577.patch.cd562ab86264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171577#discussion_r892050600
X-GitHub-Login: yrd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/playwright/driver.nix b/pkgs/development/python-modules/playwright/driver.nix
> @@ -0,0 +1,37 @@
> [...]
> +        install $downloadedFile $out/driver/playwright-${playwrightVersion}-${suffix}.zip
> +      '';
> +    };
> +  installPhase = ''
> +    mkdir -p $out/driver
> +    cp -r driver/* $out/driver
> +  '';
> +}

Since you're not actually unarchiving, this can be simplified a bit. You don't even need to wrap it in another `mkDerivation`:

```suggestion
let
  inherit (stdenv.hostPlatform) system;
  selectSystem = attrs: attrs.${system} or (throw "Unsupported system: ${system}");
  suffix = selectSystem {
    x86_64-linux = "linux";
    aarch64-linux = "linux-arm64";
    x86_64-darwin = "mac";
    aarch64-darwin = "mac-arm64";
  };
  sha256 = selectSystem {
    x86_64-linux = "sha256-RyTYrIBMIFuIfr/WRH+qXf3DcQvEDLBePD1PeKzY93c=";
    aarch64-linux = "sha256-u5OtIVygcVQALqxWO/bEhf7jaGC6PtY/1sqrb5GH/kM=";
    x86_64-darwin = "sha256-KTg4nt/MZL7PzBCsU0Y9Pq9j2QEbG3iOdhWdC66romQ=";
    aarch64-darwin = "sha256-xdrWn+fZC0QbUe3uCqWErtTaSKWOIwp+0zLLSFXnA/A=";
  };
in
fetchurl {
  name = "playwright-driver";

  url = "https://playwright.azureedge.net/builds/driver/playwright-${playwrightVersion}-${suffix}.zip";
  inherit sha256;
  recursiveHash = true;

  downloadToTemp = true;

  postFetch = ''
    mkdir -p $out/driver/
    install "$downloadedFile" $out/driver/playwright-${playwrightVersion}-${suffix}.zip
  '';
}
```

Note that the hashes should *probably* not change because the recursive calculation mode should yield the same results, unless I'm missing something here.
