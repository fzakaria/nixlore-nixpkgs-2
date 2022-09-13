From: "aveltras" <aveltras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cinny-desktop: add darwin support
Date: Tue, 13 Sep 2022 15:41:53 +0000
Message-ID: <190876.rc969794626@nixpkgs.nixlore.dev>
In-Reply-To: <190876.rc969240123@nixpkgs.nixlore.dev>
References: <190876@nixpkgs.nixlore.dev> <190876.rc969240123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190876#discussion_r969794626
X-GitHub-Login: aveltras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/cinny-desktop/linux.nix b/pkgs/applications/networking/instant-messengers/cinny-desktop/linux.nix
> @@ -0,0 +1,48 @@
> [...]
> +  dontBuild = true;
> +  dontWrapGApps = true;
> +
> +  installPhase = ''
> +    runHook preInstall
> +    cp -r usr $out
> +
> +    # Environment variable fixes a blank window on nvidia:

I'm not sure if there are any adverse effects for nvidia users but i don't know the implications of disabling composition mode for non nvidia users either (maybe worse performance or anything, i don't know). What I did in the initial PR was to make this override conditional in the package inputs but even that was rejected when reviewed so I don't think we should add this back.
