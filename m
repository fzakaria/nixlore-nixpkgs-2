From: "AmandaCameron" <AmandaCameron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/steam: Add fonts to /usr/share/fonts in the FHS
Date: Sat, 15 Oct 2022 14:47:11 +0000
Message-ID: <195521.c1279760020@nixpkgs.nixlore.dev>
In-Reply-To: <195521@nixpkgs.nixlore.dev>
References: <195521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195521#issuecomment-1279760020
X-GitHub-Login: AmandaCameron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fhsenv.nix doesn't have access to the nixos configuration does it? This
passes through the nixos fonts.fonts option so that the user's selected
fonts can be accessed by the steam FHS when under NixOS

On Sat, Oct 15, 2022 at 4:33 AM xaverdh ***@***.***> wrote:

> ***@***.**** commented on this pull request.
> ------------------------------
>
> In nixos/modules/programs/steam.nix
> <https://github.com/NixOS/nixpkgs/pull/195521#discussion_r996274496>:
>
> > @@ -6,6 +6,14 @@ let
>    cfg = config.programs.steam;
>
>    steam = pkgs.steam.override {
> +    extraPkgs = pkgs: [
>
> Well you could do something like
>
> lib.makeOverridable
>   ( { extraPkgs, ... ***@***.***:
>     steam.override (args // { extraPkgs = pkgs: [...] ++ extraPkgs pkgs; }) )
>   { extraPkgs = pkgs: []; }
>
> (by the way, someone more experienced should check if that is the correct
> way to do it).
>
> But its probably easier to edit fhsenv.nix instead..
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/195521#discussion_r996274496>, or
> unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AAA37TTV5GTIJYGG532B43TWDJT4XANCNFSM6AAAAAARCHVOIY>
> .
> You are receiving this because you authored the thread.Message ID:
> ***@***.***>
>
