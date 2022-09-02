From: "ThibaultLemaire" <ThibaultLemaire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gzdoom: Fix kdialog not found
Date: Fri, 02 Sep 2022 20:57:07 +0000
Message-ID: <187713.rc962009257@nixpkgs.nixlore.dev>
In-Reply-To: <187713.rc950858882@nixpkgs.nixlore.dev>
References: <187713@nixpkgs.nixlore.dev> <187713.rc950858882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187713#discussion_r962009257
X-GitHub-Login: ThibaultLemaire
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

Correct me if I'm wrong, but gzdoom would still crash with `kdialog not found` if kdialog is not installed. I.e. for anyone not on KDE. I don't think that is something we want.
