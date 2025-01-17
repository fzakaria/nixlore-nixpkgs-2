From: "kolaente" <kolaente@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vikunja-desktop: init at 0.24.6
Date: Fri, 17 Jan 2025 12:11:10 +0000
Message-ID: <195231.rc1920102572@nixpkgs.nixlore.dev>
In-Reply-To: <195231.rc1916850285@nixpkgs.nixlore.dev>
References: <195231@nixpkgs.nixlore.dev> <195231.rc1916850285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195231#discussion_r1920102572
X-GitHub-Login: kolaente
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/vikunja-desktop/package.nix b/pkgs/by-name/vi/vikunja-desktop/package.nix
> @@ -0,0 +1,119 @@
> [...]
> +  ];
> +
> +  buildPhase = ''
> +    runHook preBuild
> +
> +    sed -i "s/\$${version}/${version}/g" package.json
> +    sed -i "s/\"version\": \".*\"/\"version\": \"${version}\"/" package.json
> +

But don't we need the frontend files in the binary in any case?
