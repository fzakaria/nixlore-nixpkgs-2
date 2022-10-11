From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Gitlab runner clear docker cache
Date: Tue, 11 Oct 2022 17:23:04 +0000
Message-ID: <195488.rc992600551@nixpkgs.nixlore.dev>
In-Reply-To: <195488.patch.5457fdf27380@nixpkgs.nixlore.dev>
References: <195488@nixpkgs.nixlore.dev> <195488.patch.5457fdf27380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195488#discussion_r992600551
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/continuous-integration/gitlab-runner/default.nix b/pkgs/development/tools/continuous-integration/gitlab-runner/default.nix
> @@ -14,6 +14,9 @@ buildGoModule rec {
>      "-X ${commonPackagePath}.REVISION=v${version}"
>    ];
>  
> +  # For patchShebangs
> +  buildInputs = [ bash ];

I don't understand why this is needed. Is it needed at runtime or build time? If buildtime it should go to `nativeBuildInputs`.
