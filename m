From: "rbreslow" <rbreslow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dcm2niix: add DICOM validation tests
Date: Mon, 25 Apr 2022 18:12:34 +0000
Message-ID: <170299.rc857899468@nixpkgs.nixlore.dev>
In-Reply-To: <170299.patch.c9019ecc383b@nixpkgs.nixlore.dev>
References: <170299@nixpkgs.nixlore.dev> <170299.patch.c9019ecc383b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170299#discussion_r857899468
X-GitHub-Login: rbreslow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/dcm2niix/tests/dicom-validation/default.nix b/pkgs/applications/science/biology/dcm2niix/tests/dicom-validation/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    cp -R "$src/Ref" "$basedir"
> +
> +    "$src/batch.sh"
> +  '';
> +
> +  installPhase = ''
> +    touch "$out"
> +  '';

This is required for Nix to think the tests are successful. Let me know if there is a more idiomatic way of writing a test case.
