From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] loupe: init at unstable-2023-03-14
Date: Thu, 24 Nov 2022 16:50:30 +0000
Message-ID: <202692.rc1031704669@nixpkgs.nixlore.dev>
In-Reply-To: <202692.rc1031683762@nixpkgs.nixlore.dev>
References: <202692@nixpkgs.nixlore.dev> <202692.rc1031683762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202692#discussion_r1031704669
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/loupe/default.nix b/pkgs/applications/graphics/loupe/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +    wrapGAppsHook4
> +  ] ++ (with rustPlatform; [
> +    cargoSetupHook
> +    rust.cargo
> +    rust.rustc
> +  ]);
> +
> +  buildInputs = [

That sounds like the issue is just about animation. Most webp images should be just static: https://developers.google.com/speed/webp/gallery1
