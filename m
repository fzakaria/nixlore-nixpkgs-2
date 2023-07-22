From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pipewire-screenaudio: init at 0.3.2
Date: Sat, 22 Jul 2023 12:38:19 +0000
Message-ID: <244538.rc1271291859@nixpkgs.nixlore.dev>
In-Reply-To: <244538.patch.3c5b0404ed7c@nixpkgs.nixlore.dev>
References: <244538@nixpkgs.nixlore.dev> <244538.patch.3c5b0404ed7c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244538#discussion_r1271291859
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/pipewire-screenaudio/default.nix b/pkgs/applications/misc/pipewire-screenaudio/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +    hexdump
> +    jq
> +    pipewire
> +    psmisc
> +  ];
> +
> +  postInstall = ''
> +    runHook preInstall

Post install does not need the runHooks. Also, can you use substituteInPlace instead of sed?
