From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flutter.engine: init
Date: Tue, 24 Jan 2023 21:26:47 +0000
Message-ID: <212328.rc1085942159@nixpkgs.nixlore.dev>
In-Reply-To: <212328.rc1085923131@nixpkgs.nixlore.dev>
References: <212328@nixpkgs.nixlore.dev> <212328.rc1085923131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212328#discussion_r1085942159
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/depot_tools/default.nix b/pkgs/development/tools/depot_tools/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +      linux-ppc64     sha256  79425c0795fb8ba12b39a8856bf7ccb853e85def4317aa6413222f307d4c2dbd
> +      linux-ppc64le   sha256  f9b3d85dde70f1b78cd7a41d2477834c15ac713a59317490a4cdac9f8f092325
> +      linux-riscv64   sha256  bd695164563a66e8d3799e8835f90a398fbae9a4eec24e876c92d5f213943482
> +      linux-s390x     sha256  6f501af80541e733fda23b4208a21ea05919c95d236036a2121e6b6334a2792c
> +      mac-amd64       sha256  41d05580c0014912d6c32619c720646fd136e4557c9c7d7571ecc8c0462733a1
> +      mac-arm64       sha256  dc672bd16d9faf277dd562f1dc00644b10c03c5d838d3cc3d3ea29925d76d931
> +      windows-386     sha256  fa6ed0022a38ffc51ff8a927e3947fe7e59a64b2019dcddca9d3afacf7630444
> +      windows-amd64   sha256  b5423e4b4429837f7fe4d571ce99c068aa0ccb37ddbebc1978a423fd2b0086df

I have the same issue still.
```
++ nix-env -f /nix/store/dcf5flz6axxk8hs8kjar7bxba8ylzgn5-source --show-trace --argstr system x86_64-linux --arg config '{ allowAliases = false; }' --option experimental-features no-url-literals -qa --drv-path --system-filter '*' --system --option build-users-group ''
error: path '/build/store/jphlj2zarjlvfacfxsdxj7242lw0v41j-depot_tools-25cf783.drv' is not valid

       … while realising the context of path '/build/store/7jx3896pdcigj9wbxvy8awapynqyvfkr-depot_tools-25cf783/cipd_client_version'

       at /nix/store/dcf5flz6axxk8hs8kjar7bxba8ylzgn5-source/pkgs/development/tools/depot_tools/default.nix:33:15:

           32|     # Get from "cipd_client_version" in depot_tools
           33|     version = readFile "${src.outPath}/cipd_client_version";
             |               ^
           34|

       … while evaluating the attribute 'version'

       at /nix/store/dcf5flz6axxk8hs8kjar7bxba8ylzgn5-source/pkgs/development/tools/depot_tools/default.nix:33:5:

           32|     # Get from "cipd_client_version" in depot_tools
           33|     version = readFile "${src.outPath}/cipd_client_version";
             |     ^
           34|

       … while evaluating the attribute 'version'

       at /nix/store/dcf5flz6axxk8hs8kjar7bxba8ylzgn5-source/pkgs/development/tools/cipd/default.nix:7:17:

            6|   pname = "cipd";
            7|   inherit (cipd) version;
             |                 ^
            8|

       … while calling anonymous lambda

       at /nix/store/dcf5flz6axxk8hs8kjar7bxba8ylzgn5-source/lib/strings.nix:1004:3:

         1003|   in
         1004|   string:
             |   ^
         1005|   # First detect the common case of already valid strings, to speed those up

       … from call site

       at /nix/store/dcf5flz6axxk8hs8kjar7bxba8ylzgn5-source/pkgs/stdenv/generic/make-derivation.nix:303:9:

          302|         in
          303|         lib.strings.sanitizeDerivationName (
             |         ^
          304|           if attrs ? name
```
