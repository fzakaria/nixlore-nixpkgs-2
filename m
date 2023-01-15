From: "dit7ya" <dit7ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] windmill: init at 1.60.0
Date: Sun, 15 Jan 2023 05:14:30 +0000
Message-ID: <186810.rc1070504207@nixpkgs.nixlore.dev>
In-Reply-To: <186810.rc1070419975@nixpkgs.nixlore.dev>
References: <186810@nixpkgs.nixlore.dev> <186810.rc1070419975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186810#discussion_r1070504207
X-GitHub-Login: dit7ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/windmill/ui.nix b/pkgs/servers/windmill/ui.nix
> @@ -0,0 +1,30 @@
> [...]
> +  preBuild = ''
> +    npm run generate-backend-client
> +  '';
> +
> +  installPhase = ''
> +    mkdir -p $out/share
> +    mv build $out/share/windmill-frontend
> +  '';

Added meta, but did not make sense not to use the package name in the description. Hope that is alright, since this is not a top-level package.
