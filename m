From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libreoffice: add templates to dolphin "create new" menu
Date: Sat, 30 Apr 2022 15:41:43 +0000
Message-ID: <170809.rc862368819@nixpkgs.nixlore.dev>
In-Reply-To: <170809.patch.010e2e5b12e2@nixpkgs.nixlore.dev>
References: <170809@nixpkgs.nixlore.dev> <170809.patch.010e2e5b12e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170809#discussion_r862368819
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/libreoffice/wrapper.nix b/pkgs/applications/office/libreoffice/wrapper.nix
> @@ -1,19 +1,33 @@
> [...]
> -  inherit libreoffice dbus;
> -  meta = libreoffice.meta;
> +  inherit dbus libreoffice bash;
> +
> +  dontConfigure = true;
> +  dontBuild = true;
> +
> +  installPhase = ''

When overriding `installPhase`, you should also provide `runHook preInstall` and `runHook postInstall`. Though, in this case, it is better to rely on the default `installPhase`. See <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md> for more info.
