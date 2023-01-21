From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qdmr: init at 0.11.2, added janik as maintainer
Date: Sat, 21 Jan 2023 19:56:15 +0000
Message-ID: <209733.rc1083329157@nixpkgs.nixlore.dev>
In-Reply-To: <209733.patch.68e10c242b23@nixpkgs.nixlore.dev>
References: <209733@nixpkgs.nixlore.dev> <209733.patch.68e10c242b23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209733#discussion_r1083329157
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/qdmr.nix b/nixos/modules/programs/qdmr.nix
> @@ -0,0 +1,30 @@
> [...]
> +  ###### interface
> +  options = {
> +    programs.qdmr = {
> +      enable = lib.mkEnableOption (lib.mdDoc ''
> +        Whether to configure system to use qdmr.
> +        To grant access to a user, it must be part of dialout group:
> +        `users.users.alice.extraGroups = [ "dialout" ];`"
> +      '');

`mkEnableOption` adds extra text at the beginning and end of the provided text. please reword to accomodate this, or override the entire description if rewording isn't feasible. (there's also an extra `"` at the end of the text given here)
