From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Introduce `types.orderOf`
Date: Mon, 07 Sep 2020 20:24:57 +0000
Message-ID: <97392.rc484560470@nixpkgs.nixlore.dev>
In-Reply-To: <97392.rc484555424@nixpkgs.nixlore.dev>
References: <97392@nixpkgs.nixlore.dev> <97392.rc484555424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97392#discussion_r484560470
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -302,6 +302,86 @@ rec {
> [...]
> +          options = {
> +            data = mkOption {
> +              type = elemType;
> +              description = ''
> +                The contents of the DAG entry.
> +              '';
> +            };
> +            after = mkOption {

Systemd also has `after` and `before` actually (see `man systemd.unit`), and those make more sense for a DAG than `wantedBy` and `wants`.
