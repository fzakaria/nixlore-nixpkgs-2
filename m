From: "doyougnu" <doyougnu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] Update Release Notes 21.11, adding Dyalog APL to interpreters
Date: Thu, 11 Nov 2021 17:29:12 +0000
Message-ID: <137054.rc747689794@nixpkgs.nixlore.dev>
In-Reply-To: <137054.rc706614985@nixpkgs.nixlore.dev>
References: <137054@nixpkgs.nixlore.dev> <137054.rc706614985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137054#discussion_r747689794
X-GitHub-Login: doyougnu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/dyalog/default.nix b/pkgs/development/interpreters/dyalog/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +        patchelf --set-interpreter $(cat $NIX_CC/nix-support/dynamic-linker) \
> +                 --set-rpath "$out/lib:${dyalogLibPath}" \
> +                 $bin || true
> +      done
> +
> +      # set a compatible TERM variable, otherwise redrawing is broken
> +      wrapProgram $out/dyalog \
> +                  --set TERM xterm \

resolved in https://github.com/NixOS/nixpkgs/pull/137054/commits/0a4c05d92c139c4acb7e05cc1e749360dced8e73
