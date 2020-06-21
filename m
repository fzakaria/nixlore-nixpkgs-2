From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kitty: 0.17.4 -> 0.18.0
Date: Sun, 21 Jun 2020 12:36:02 +0000
Message-ID: <91189.rc443215426@nixpkgs.nixlore.dev>
In-Reply-To: <91189.patch.f0e519fa1ff4@nixpkgs.nixlore.dev>
References: <91189@nixpkgs.nixlore.dev> <91189.patch.f0e519fa1ff4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91189#discussion_r443215426
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/kitty/default.nix b/pkgs/applications/misc/kitty/default.nix
> @@ -63,25 +63,32 @@ buildPythonApplication rec {
> [...]
> +    ${python.interpreter} setup.py linux-package \
> +    --update-check-interval=0 \
> +    --egl-library='${stdenv.lib.getLib libGL}/lib/libEGL.so.1' \
> +    --startup-notification-library='${libstartup_notification}/lib/libstartup-notification-1.so' \
> +    --canberra-library='${libcanberra}/lib/libcanberra.so'
> +  '';
> +
> +  doCheck = true;

unneeded, it is true by default.
