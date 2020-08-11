From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] inkscape: allow loading external extensions
Date: Tue, 11 Aug 2020 14:26:53 +0000
Message-ID: <95114.rc468624175@nixpkgs.nixlore.dev>
In-Reply-To: <95114.patch.2e0a15fce178@nixpkgs.nixlore.dev>
References: <95114@nixpkgs.nixlore.dev> <95114.patch.2e0a15fce178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95114#discussion_r468624175
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/inkscape/extensions.nix b/pkgs/applications/graphics/inkscape/extensions.nix
> @@ -0,0 +1,32 @@
> [...]
> +      rev = "11401e23889318bdefb72df6980393050299d8cc";
> +      sha256 = "1a4jhva624mbljj2k43wzi6hrxacjz4626jfk9y2fg4r4sga22mm";
> +    };
> +
> +    preferLocalBuild = true;
> +
> +    installPhase = ''
> +      mkdir -p "$out/share/inkscape/extensions"

When overriding `installPhase`, you should also provide `runHook preInstall` and `runHook postInstall`.
