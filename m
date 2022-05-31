From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nanotts: init at 2021-2-22
Date: Tue, 31 May 2022 16:01:09 +0000
Message-ID: <175266.rc885822685@nixpkgs.nixlore.dev>
In-Reply-To: <175266.patch.cfb09121486e@nixpkgs.nixlore.dev>
References: <175266@nixpkgs.nixlore.dev> <175266.patch.cfb09121486e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175266#discussion_r885822685
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/nanotts/default.nix b/pkgs/tools/audio/nanotts/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  src = fetchFromGitHub {
> +    repo = "nanotts";
> +    owner = "gmn";
> +    rev = "d8b91f3d9d524c30f6fe8098ea7a0a638c889cf9";
> +    sha256 = "sha256-bFu3U50zc90iQeWkqOsCipkueJUZI3cW5342jjYSnGI=";
> +  };
> +  nativeBuildInputs = [ autoconf automake ];
> +  buildInputs = [ libtool popt alsaLib ];

```suggestion
  strictDeps = true;
  nativeBuildInputs = [ autoconf automake libtool ];
  buildInputs = [ popt alsaLib ];
```

libtool is run during the build so it should be in nativeBuildInputs

strictDeps ensures that dependencies are correctly declared (its not the default yet sadly)
