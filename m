From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/howdy: init
Date: Tue, 14 Feb 2023 14:16:58 +0000
Message-ID: <216245.rc1105882854@nixpkgs.nixlore.dev>
In-Reply-To: <216245@nixpkgs.nixlore.dev>
References: <216245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216245#discussion_r1105882854
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/system/howdy/default.nix b/pkgs/applications/system/howdy/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +stdenvNoCC.mkDerivation {
> +  inherit (data) pname version src meta;
> +
> +  patches = [ ./howdy.patch ];
> +
> +  postPatch = ''
> +    substituteInPlace howdy/src/cli.py --replace '#/usr/bin/env python' '#${pythonInUse}/bin/python'
> +    substituteInPlace howdy/src/cli/config.py --replace '/bin/nano' '$EDITOR' # may fail if var isn't set

fail how? ideally we'd replace nano not with a variable but a script that fails loudly with an explanation like `EDITOR environment variable is not set, cannot continue`
