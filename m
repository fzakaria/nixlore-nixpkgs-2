From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ravenna-alsa-lkm-bondagit: init at unstable-2023-07-16
Date: Wed, 13 Nov 2024 11:44:38 +0000
Message-ID: <246268.rc1840110452@nixpkgs.nixlore.dev>
In-Reply-To: <246268.patch.f45d5f7b1b9f@nixpkgs.nixlore.dev>
References: <246268@nixpkgs.nixlore.dev> <246268.patch.f45d5f7b1b9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246268#discussion_r1840110452
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/ravenna-alsa-lkm-bondagit/default.nix b/pkgs/os-specific/linux/ravenna-alsa-lkm-bondagit/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    install --verbose --mode=644 -D --target-directory="$out/lib/modules/${kernel.modDirVersion}/kernel/sound/drivers/ravenna" MergingRavennaALSA.ko
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "Merging Technologies' ALSA driver implementation of Ravenna and AES67, with additional work by bondagit";
> +    homepage = "https://github.com/bondagit/ravenna-alsa-lkm";
> +    license = lib.licenses.gpl3;

GPLv3 is odd for a kernel module. Are you sure it is correct?
