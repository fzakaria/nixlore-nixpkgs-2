From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/tachidesk-server: init at 0.7.0
Date: Mon, 16 Oct 2023 12:39:37 +0000
Message-ID: <257733.rc1360594334@nixpkgs.nixlore.dev>
In-Reply-To: <257733.patch.2920ae5b5baf@nixpkgs.nixlore.dev>
References: <257733@nixpkgs.nixlore.dev> <257733.patch.2920ae5b5baf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257733#discussion_r1360594334
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/tachidesk-server.nix b/nixos/modules/services/web-apps/tachidesk-server.nix
> @@ -0,0 +1,200 @@
> [...]
> +        type = types.str;
> +        default = "/var/lib/tachidesk-server";
> +        description = mdDoc ''
> +          The path to the data directory in which Tachidesk will download scans.
> +        '';
> +      };
> +
> +      user = mkOption {

Maybe it would be possible to run this as `DynamicUser`? Or is there a reason not to? I guess `dataDir` would have to be sacrificed, but I'm not too sure.
