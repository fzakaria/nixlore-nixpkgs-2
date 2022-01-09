From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jetbrains.goland: Fix debugging
Date: Sun, 09 Jan 2022 15:47:41 +0000
Message-ID: <154016.rc780797986@nixpkgs.nixlore.dev>
In-Reply-To: <154016.patch.4cb152fceaf8@nixpkgs.nixlore.dev>
References: <154016@nixpkgs.nixlore.dev> <154016.patch.4cb152fceaf8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154016#discussion_r780797986
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jetbrains/default.nix b/pkgs/applications/editors/jetbrains/default.nix
> @@ -93,8 +93,8 @@ let
>          chmod +x $out/goland*/plugins/go/lib/dlv/linux/dlv
>  
>          # fortify source breaks build since delve compiles with -O0
> -        wrapProgram $out/goland*/plugins/go/lib/dlv/linux/dlv \
> -          --prefix disableHardening " " fortify
> +        wrapProgram $out/bin/goland \
> +          --set CGO_CPPFLAGS "-U_FORTIFY_SOURCE -D_FORTIFY_SOURCE=0"

Would be prefix not better here, so that users still have a chance to expand this?
