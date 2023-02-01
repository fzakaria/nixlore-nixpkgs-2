From: "0x4A6F" <0x4A6F@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qdmr: init at 0.11.2, added janik as maintainer
Date: Wed, 01 Feb 2023 16:33:57 +0000
Message-ID: <209733.rc1093465536@nixpkgs.nixlore.dev>
In-Reply-To: <209733.patch.d0c759feae0e@nixpkgs.nixlore.dev>
References: <209733@nixpkgs.nixlore.dev> <209733.patch.d0c759feae0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209733#discussion_r1093465536
X-GitHub-Login: 0x4A6F
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/qdmr/default.nix b/pkgs/applications/radio/qdmr/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +    cp ${src}/dist/99-qdmr.rules $out/etc/udev/rules.d/
> +  '';
> +
> +  meta = {
> +    description = "A codeplug programming tool for DMR radios";
> +    homepage = "https://dm3mat.darc.de/qdmr/";
> +    license = lib.licenses.gpl3Plus;
> +    maintainers = with lib.maintainers; [ janik _0x4A6F ];

Limit this package to `linux` for now.
```diff
+  platforms = lib.platforms.linux;
```

Adding `darwin` support can be handled in another PR.
