From: "weriomat" <weriomat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vikunja-desktop: init at 0.24.6
Date: Wed, 15 Jan 2025 15:23:49 +0000
Message-ID: <195231.rc1916850285@nixpkgs.nixlore.dev>
In-Reply-To: <195231.patch.e52cc49453a4@nixpkgs.nixlore.dev>
References: <195231@nixpkgs.nixlore.dev> <195231.patch.e52cc49453a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195231#discussion_r1916850285
X-GitHub-Login: weriomat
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

From my testing I noticed that we need to symlink the frontend before building the asar package. This may be a bad solution to the problem, I have no idea what I am doing ;)
From my understanding and looking at the extracted asar package I noticed that the `frontend` directory is copied (the symlink is resolved), this will increase the binary size by about `18MB`.
