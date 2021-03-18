From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] logseq: init at 0.0.13
Date: Thu, 18 Mar 2021 14:11:38 +0000
Message-ID: <116745.rc596908414@nixpkgs.nixlore.dev>
In-Reply-To: <116745.patch.1c126c119e64@nixpkgs.nixlore.dev>
References: <116745@nixpkgs.nixlore.dev> <116745.patch.1c126c119e64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116745#discussion_r596908414
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/logseq/default.nix b/pkgs/applications/misc/logseq/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +  '';
> +
> +  postFixup = ''
> +    makeWrapper ${electron}/bin/electron $out/bin/${pname} \
> +      --add-flags $out/share/${pname}/resources/app
> +  '';
> +
> +  passthru.updateScript = ./update.sh;

That should just work with nix-update.
