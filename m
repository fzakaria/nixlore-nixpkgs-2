From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/gollum: add options for user and group of gollum process
Date: Wed, 22 Mar 2023 11:04:25 +0000
Message-ID: <203621.c1479359191@nixpkgs.nixlore.dev>
In-Reply-To: <203621@nixpkgs.nixlore.dev>
References: <203621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203621#issuecomment-1479359191
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My point was this is more or less a standard over all in nixpkgs. Can you
be more explicit about your usecases and add a comment to explain why to do
something different than usual (in the code) ?

Le mer. 22 mars 2023 à 11:24, jooooscha ***@***.***> a écrit :

> ***@***.**** commented on this pull request.
> ------------------------------
>
> In nixos/modules/services/misc/gollum.nix
> <https://github.com/NixOS/nixpkgs/pull/203621#discussion_r1144562307>:
>
> >    };
>
>    config = mkIf cfg.enable {
>
> -    users.users.gollum = {
> -      group = config.users.users.gollum.name;
> +    users.users.gollum = mkIf (cfg.user == "gollum") {
>
> I wanted to always create a user, originally, but @RaitoBezarius
> <https://github.com/RaitoBezarius> said I should change it.
>
> This is my first PR for nix packages, I don't know your coding style or
> preferred defaults. Therefore, I just followed his suggestion.
>
> However, I think your idea is much better. I will change it back, as soon
> as I have time.
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/203621#discussion_r1144562307>, or
> unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AACMZRDOBTEORAGHQFLVTEDW5LHMTANCNFSM6AAAAAASOTZ6LQ>
> .
> You are receiving this because you were mentioned.Message ID:
> ***@***.***>
>
