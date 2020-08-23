From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Rework androidenv package list generation
Date: Sun, 23 Aug 2020 22:35:18 +0000
Message-ID: <89775.rc475275612@nixpkgs.nixlore.dev>
In-Reply-To: <89775.patch.5b91d4ab6574@nixpkgs.nixlore.dev>
References: <89775@nixpkgs.nixlore.dev> <89775.patch.5b91d4ab6574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89775#discussion_r475275612
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/mobile/androidenv/compose-android-packages.nix b/pkgs/development/mobile/androidenv/compose-android-packages.nix
> @@ -253,6 +272,28 @@ rec {
> [...]
> +      ${
> +        if (builtins.length sdkPreviewLicenseHashes) > 0 then ''
> +            echo "Accepting Android SDK Preview license with the following hashes:"
> +            tee $license_dir/android-sdk-preview-license <<EOF
> +${builtins.concatStringsSep "\n" sdkPreviewLicenseHashes}
> +EOF
> +        '' else ""
> +      }

Going to test building these using pkgs.writeText and linking them in.
