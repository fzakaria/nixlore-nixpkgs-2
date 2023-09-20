From: "Tom-Hubrecht" <Tom-Hubrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] plausible: 1.4.4 -> 2.0.0
Date: Wed, 20 Sep 2023 12:16:40 +0000
Message-ID: <253687.rc1331541900@nixpkgs.nixlore.dev>
In-Reply-To: <253687.patch.c4574a95c510@nixpkgs.nixlore.dev>
References: <253687@nixpkgs.nixlore.dev> <253687.patch.c4574a95c510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253687#discussion_r1331541900
X-GitHub-Login: Tom-Hubrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/plausible/default.nix b/pkgs/servers/web-apps/plausible/default.nix
> @@ -24,22 +23,40 @@ let
> [...]
> +      runHook preInstall
> +      cp -r . "$out"
> +      runHook postInstall
> +    '';
> +  };
> +
> +  tracker = buildNpmPackage {
> +    pname = "${pname}-tacker";

`pname = "${pname}-tracker"`;
