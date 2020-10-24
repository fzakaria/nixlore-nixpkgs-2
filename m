From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: use official build settings
Date: Sat, 24 Oct 2020 09:58:37 +0000
Message-ID: <101467.rc511373047@nixpkgs.nixlore.dev>
In-Reply-To: <101467.patch.7e353a307e44@nixpkgs.nixlore.dev>
References: <101467@nixpkgs.nixlore.dev> <101467.patch.7e353a307e44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101467#discussion_r511373047
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/chromium/common.nix b/pkgs/applications/networking/browsers/chromium/common.nix
> @@ -163,11 +158,24 @@ let
> [...]
> +          find "third_party/$lib" -type f \
> +            \! -path "third_party/$lib/chromium/*" \
> +            \! -path "third_party/$lib/google/*" \
> +            \! -path "third_party/harfbuzz-ng/utils/hb_scoped.h" \
> +            \! -regex '.*\.\(gn\|gni\|isolate\)' \
> +            -delete
> +        fi
> +      done

Makes sense to have this at the top, though moving and changing such a block in one commit makes reviewing the diff a bit more difficult (but then again `--color-moved` often helps).
