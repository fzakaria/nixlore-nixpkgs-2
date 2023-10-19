From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] c2FmZQ: init at 0.4.8
Date: Thu, 19 Oct 2023 07:19:30 +0000
Message-ID: <258558.rc1365028508@nixpkgs.nixlore.dev>
In-Reply-To: <258558.rc1364123690@nixpkgs.nixlore.dev>
References: <258558@nixpkgs.nixlore.dev> <258558.rc1364123690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258558#discussion_r1365028508
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/c2FmZQ-server.nix b/nixos/modules/services/web-apps/c2FmZQ-server.nix
> @@ -0,0 +1,158 @@
> [...]
> +in {
> +  options.services.c2FmZQ-server = {
> +    enable = mkEnableOption "c2FmZQ-server";
> +
> +    database = mkOption {
> +      type = types.str;
> +      default = "%S/c2FmZQ-server/data";
> +      description = "Use the database in `DIR`";

These specifiers are all in [`man systemd.unit`](https://www.freedesktop.org/software/systemd/man/latest/systemd.unit.html#Specifiers). I don't think that we have to document systemd-specific things inside a systemd unit when the systemd documentation already has all the details. I grepped though `nixos/modules` and I couldn't find any single instance of `%S` that has a comment.
