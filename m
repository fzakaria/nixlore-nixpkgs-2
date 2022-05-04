From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qt6: init at 6.3.0
Date: Wed, 04 May 2022 21:39:39 +0000
Message-ID: <169296.rc865407247@nixpkgs.nixlore.dev>
In-Reply-To: <169296.rc865382560@nixpkgs.nixlore.dev>
References: <169296@nixpkgs.nixlore.dev> <169296.rc865382560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169296#discussion_r865407247
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/modules/qtwebengine.nix b/pkgs/development/libraries/qt-6/modules/qtwebengine.nix
> @@ -0,0 +1,335 @@
> [...]
> +      cd src/3rdparty/chromium;
> +
> +      # Manually fix unsupported shebangs
> +      substituteInPlace third_party/harfbuzz-ng/src/src/update-unicode-tables.make \
> +        --replace "/usr/bin/env -S make -f" "/usr/bin/make -f" || true
> +      substituteInPlace third_party/webgpu-cts/src/tools/deno \
> +        --replace "/usr/bin/env -S deno" "/usr/bin/deno" || true
> +      patchShebangs .

workaround for #77539
