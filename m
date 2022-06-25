From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] confluencepot: init at 1.0.0
Date: Sat, 25 Jun 2022 08:38:52 +0000
Message-ID: <178170.rc906655250@nixpkgs.nixlore.dev>
In-Reply-To: <178170.rc901014800@nixpkgs.nixlore.dev>
References: <178170@nixpkgs.nixlore.dev> <178170.rc901014800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178170#discussion_r906655250
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/confluencepot/default.nix b/pkgs/servers/confluencepot/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +
> +  postPatch = ''
> +    substituteInPlace confluencePot.go \
> +      --replace "confluence.html" "$out/share/confluence.html"
> +  '';
> +
> +  postInstall = lib.optionalString (!stdenv.isDarwin) ''
> +    mv $out/bin/confluencePot $out/bin/$pname

Thanks for the feedback. Updated.
