From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gzdoom: Fix kdialog not found
Date: Sun, 21 Aug 2022 14:56:01 +0000
Message-ID: <187713.rc950858882@nixpkgs.nixlore.dev>
In-Reply-To: <187713.patch.ed3b06d8b5ef@nixpkgs.nixlore.dev>
References: <187713@nixpkgs.nixlore.dev> <187713.patch.ed3b06d8b5ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187713#discussion_r950858882
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/gzdoom/default.nix b/pkgs/games/gzdoom/default.nix
> @@ -83,6 +83,10 @@ let
>        runHook postInstall
>      '';
>  
> +    fixupPhase = ''
> +      wrapProgram $out/lib/gzdoom/gzdoom --prefix PATH ":" ${lib.makeBinPath [ plasma5Packages.kdialog ]}

maybe we want /run/current-system/sw/bin/ here? this would probably be a bit impure but we wouldn't increase the closure size by default
