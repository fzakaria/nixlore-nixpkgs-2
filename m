From: "Eken-beep" <Eken-beep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wmenu: init at 0.1.2
Date: Mon, 13 Mar 2023 19:59:12 +0000
Message-ID: <218300.rc1134554795@nixpkgs.nixlore.dev>
In-Reply-To: <218300.rc1134513259@nixpkgs.nixlore.dev>
References: <218300@nixpkgs.nixlore.dev> <218300.rc1134513259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218300#discussion_r1134554795
X-GitHub-Login: Eken-beep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/wmenu/default.nix b/pkgs/applications/misc/wmenu/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  patches = [
> +    (fetchpatch {
> +      url = "https://git.sr.ht/~adnano/wmenu/commit/ba10072cdec9b0d4b51bcf305ff27dcf3003ae42.patch";
> +      hash = "sha256-XF7xmEnsKlExMJQ5iS7wQG9Ja6ocrR0YvQuWFfByKVA=";
> +    })
> +  ];
> +
> +  nativeBuildInputs = [ pkg-config meson ninja wayland-protocols scdoc ];

Breaks for me too with strictDeps on... Should this be reverted, I mean it worked fine with everything in buildInputs.
