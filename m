From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] microplane: init at 0.0.25
Date: Tue, 29 Dec 2020 06:26:01 +0000
Message-ID: <107861.rc549583612@nixpkgs.nixlore.dev>
In-Reply-To: <107861.rc549565953@nixpkgs.nixlore.dev>
References: <107861@nixpkgs.nixlore.dev> <107861.rc549565953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107861#discussion_r549583612
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/microplane/default.nix b/pkgs/tools/misc/microplane/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  goDeps = ./deps.nix;
> +
> +  buildFlagsArray = ''
> +    -ldflags="-s -w -X main.version=v${version}"
> +  '';
> +
> +  postInstall = ''
> +    mv $out/bin/microplane $out/bin/mp

If `mp` is such a recurring name in official documentations and tutorials, I suggest you create a symlink instead of moving. It will provide no surprises to new users.
