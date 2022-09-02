From: "ThibaultLemaire" <ThibaultLemaire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gzdoom: Fix kdialog not found
Date: Fri, 02 Sep 2022 21:16:19 +0000
Message-ID: <187713.rc962019526@nixpkgs.nixlore.dev>
In-Reply-To: <187713.rc950858882@nixpkgs.nixlore.dev>
References: <187713@nixpkgs.nixlore.dev> <187713.rc950858882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187713#discussion_r962019526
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

It does when it can't find any IWAD files. See [the issue that prompted this change](https://github.com/NixOS/nixpkgs/issues/154918). (Depends on your definition of "crashing". The program exits without any further information, I don't think that's expected behaviour)
