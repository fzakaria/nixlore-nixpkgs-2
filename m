From: "TheBrainScrambler" <TheBrainScrambler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] normcap: init at 0.4.4
Date: Wed, 06 Sep 2023 17:06:32 +0000
Message-ID: <253578.rc1317593643@nixpkgs.nixlore.dev>
In-Reply-To: <253578.patch.cbe40c63c0b8@nixpkgs.nixlore.dev>
References: <253578@nixpkgs.nixlore.dev> <253578.patch.cbe40c63c0b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253578#discussion_r1317593643
X-GitHub-Login: TheBrainScrambler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/normcap/default.nix b/pkgs/applications/graphics/normcap/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  postPatch = ''
> +    sed -i 's|PySide6-Essentials = "6.5.1"||' pyproject.toml
> +  '';
> +
> +  meta = with lib; {
> +    description = "OCR powered screen-capture tool to capture information instead of images";
> +    homepage = "https://dynobo.github.io/normcap/";
> +    license = licenses.gpl3;

`gpl3` is deprecated. According to https://github.com/dynobo/normcap/blob/main/LICENSE this should be `gpl3Plus`
