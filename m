From: "evanjs" <evanjs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/openrazer: Change plugdev group to openrazer
Date: Tue, 20 Jul 2021 19:54:43 +0000
Message-ID: <130625.rc673436799@nixpkgs.nixlore.dev>
In-Reply-To: <130625.rc672234986@nixpkgs.nixlore.dev>
References: <130625@nixpkgs.nixlore.dev> <130625.rc672234986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130625#discussion_r673436799
X-GitHub-Login: evanjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/openrazer.nix b/nixos/modules/hardware/openrazer.nix
> @@ -49,7 +49,11 @@ in
> [...]
>    options = {
>      hardware.openrazer = {
> -      enable = mkEnableOption "OpenRazer drivers and userspace daemon";
> +      enable = mkEnableOption ''
> +        OpenRazer drivers and userspace daemon.
> +        Any users that wish to make use of the daemon need to be
> +        members of the "plugdev" group.
> +      '';

Just saw this change now and was initially confused about the intent/cause for this change. 

The first question that came to mind (before catching up on comments) was “oh, what changed upstream?”

Do we already specify _why_ this change is required in the changelog? 

And if not, might including a note regarding said decision help give some context for the change that wouldn’t require referring to this issue?

e.g. “the openrazer … modules now require the `openrazer` group rather than `plugdev` because/so that…”

Side note: I have no experience with security wrappers, but I do wonder if we could handle this like the [wireshark module](https://github.com/NixOS/nixpkgs/blob/6b940846e99cedd10eafbc301e467972ade1afec/nixos/modules/programs/wireshark.nix#L34) does.
