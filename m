From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] anki: 2.1.15 -> 2.1.60
Date: Fri, 07 Apr 2023 11:19:48 +0000
Message-ID: <221229.rc1160636457@nixpkgs.nixlore.dev>
In-Reply-To: <221229.rc1160332400@nixpkgs.nixlore.dev>
References: <221229@nixpkgs.nixlore.dev> <221229.rc1160332400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221229#discussion_r1160636457
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/anki/default.nix b/pkgs/games/anki/default.nix
> @@ -1,199 +1,264 @@
> [...]
> +    '';
> +
> +    installPhase = ''
> +      mv node_modules $out
> +    '';
> +  };
> +in
> +python39.pkgs.buildPythonApplication {

We might be able to, but upstream uses 3.9 so I thought 3.9 would be less likely to have subtle bugs.

Should I be trying to update? Python 3.9 is still supported for a couple years upstream, so I figured nixpkgs would keep it around for that duration too.
