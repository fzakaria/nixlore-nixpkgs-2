From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gzdoom: Fix kdialog not found
Date: Fri, 02 Sep 2022 21:04:31 +0000
Message-ID: <187713.rc962014671@nixpkgs.nixlore.dev>
In-Reply-To: <187713.rc950858882@nixpkgs.nixlore.dev>
References: <187713@nixpkgs.nixlore.dev> <187713.rc950858882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187713#discussion_r962014671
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

it should not crash, at least it does not crash for me. I believe the kdialog not found is just a warning. having gzdoom depend on kdialog would pull like 500MB of additional dependencies down if you haven't had KDE installed already, thats a lot of overhead
