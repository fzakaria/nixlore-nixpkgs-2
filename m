From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/please: init module
Date: Sun, 09 Oct 2022 17:43:43 +0000
Message-ID: <192671.rc990817769@nixpkgs.nixlore.dev>
In-Reply-To: <192671.patch.159d64a73ab5@nixpkgs.nixlore.dev>
References: <192671@nixpkgs.nixlore.dev> <192671.patch.159d64a73ab5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192671#discussion_r990817769
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/please.nix b/nixos/modules/security/please.nix
> @@ -0,0 +1,106 @@
> [...]
> +      };
> +
> +    security.please.settings = rec {
> +      wheel_run_as_root = {
> +        type = "run";
> +        name = "wheel";
> +        group = true;
> +        target = "root";

I wonder if this should become `.*`, since `wheel` should also be able to become any user (just like with `sudo` and `doas`). (If you decide to do this, I'd also change the names to be something like `wheel_run` or `wheel_run_as_any`.)

EDIT: I haven't actually tried to use please yet, so maybe being able to target root allows you to target any user (since you could then just go to root and then to any user from root).
