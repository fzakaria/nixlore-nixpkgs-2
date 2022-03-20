From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] nixos: systemd: split module up into multiple files
Date: Sun, 20 Mar 2022 15:11:15 +0000
Message-ID: <164016.rc830630955@nixpkgs.nixlore.dev>
In-Reply-To: <164016.rc830619102@nixpkgs.nixlore.dev>
References: <164016@nixpkgs.nixlore.dev> <164016.rc830619102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164016#discussion_r830630955
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd/coredump.nix b/nixos/modules/system/boot/systemd/coredump.nix
> @@ -0,0 +1,58 @@
> [...]
> +with lib;
> +
> +let
> +  cfg = config.systemd.coredump;
> +  systemd = config.systemd.package;
> +in {
> +  options = {
> +    systemd.coredump.enable = mkOption {

Meh, most files followed the `options = {` style approach, so I followed by example. It's fine to change them all and I'm fine to do that, but it seems more fitting in a separate PR.

In this PR I was asked to keep the styling like it was in its previous form. I have done so and stopped using a formatter.

If there is an unwritten rule that `options.* =` style approach should be taken, let's write that down somewhere (linting rules?). and apply those repo-wide.
