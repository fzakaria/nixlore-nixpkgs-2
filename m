From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mate-utils pulls inkscape to the system
Date: Thu, 10 Mar 2022 20:41:01 +0000
Message-ID: <163590.c1064483972@nixpkgs.nixlore.dev>
In-Reply-To: <163590@nixpkgs.nixlore.dev>
References: <163590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/163590#issuecomment-1064483972
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not sure why would we even want to add the data directories of icon dependencies into `XDG_DATA_DIRS`. The app’s own icons should be covered by https://github.com/NixOS/nixpkgs/blob/b3b026509758cebbaa4e3173c1f1531102b28b64/pkgs/build-support/setup-hooks/wrap-gapps-hook/wrap-gapps-hook.sh#L27, and adding icon themes like `adwaita-icon-theme` will not work unless the user also configures the system to use that theme (in which case they should have the theme installed). Or the package contains icons in the fallback (`hicolor`) theme – but that should mostly just contain application icons (not something most apps would want to use).
