From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tdesktop: 2.3.0 -> 2.4.3 and enable webrtc
Date: Fri, 16 Oct 2020 20:53:17 +0000
Message-ID: <100450.rc506716114@nixpkgs.nixlore.dev>
In-Reply-To: <100450.patch.6374e2a840e2@nixpkgs.nixlore.dev>
References: <100450@nixpkgs.nixlore.dev> <100450.patch.6374e2a840e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100450#discussion_r506716114
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/telegram/tdesktop/default.nix b/pkgs/applications/networking/instant-messengers/telegram/tdesktop/default.nix
> @@ -82,6 +85,10 @@ mkDerivation rec {
>    # TODO: Package mapbox-variant
>  
>    postFixup = ''
> +    # Nuke refs to `tg_owt` which is introduced by `__FILE__` in headers.
> +    sed -E "s|($NIX_STORE/)[a-z0-9]{32}(-${tg_owt.name})|\1eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee\2|g" \
> +      --in-place $out/bin/telegram-desktop
> +

Awesome, thanks for bringing that up! I was hoping something like that would exist but only found `nuke-refs` from a quick search :o We'll change that soon then :)

**Edit:** Resolved as part of 253c9cb0b8fe4c3ef3ee9d45d9dbc7a036dbbf93.
