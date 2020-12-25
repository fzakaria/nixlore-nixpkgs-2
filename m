From: "nek0" <nek0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] epkowa: add support for 'Perfection V37/V370' scanners
Date: Fri, 25 Dec 2020 19:10:41 +0000
Message-ID: <107584.rc548903317@nixpkgs.nixlore.dev>
In-Reply-To: <107584.rc548902172@nixpkgs.nixlore.dev>
References: <107584@nixpkgs.nixlore.dev> <107584.rc548902172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107584#discussion_r548903317
X-GitHub-Login: nek0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/drivers/epkowa/default.nix b/pkgs/misc/drivers/epkowa/default.nix
> @@ -65,6 +65,40 @@ let plugins = {
> [...]
> +    nativeBuildInputs = [ autoPatchelfHook rpm ];
> +
> +    installPhase = ''
> +      cd plugins
> +      ${rpm}/bin/rpm2cpio iscan-plugin-perfection-v370-*.x86_64.rpm | ${cpio}/bin/cpio -idmv
> +
> +
> +      mkdir $out{,/share,/lib}

fixed in 70367f5bc9f. Merry christmas to you too.
