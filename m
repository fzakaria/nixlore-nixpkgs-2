From: "netcrns" <netcrns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] sozu: 0.11.56 -> 0.12.0, nixos/sozu: init
Date: Wed, 21 Apr 2021 02:21:46 +0000
Message-ID: <120010.rc617154775@nixpkgs.nixlore.dev>
In-Reply-To: <120010.rc617130200@nixpkgs.nixlore.dev>
References: <120010@nixpkgs.nixlore.dev> <120010.rc617130200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120010#discussion_r617154775
X-GitHub-Login: netcrns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/sozu.nix b/nixos/modules/services/networking/sozu.nix
> @@ -0,0 +1,299 @@
> [...]
> +    settings = mkOption {
> +      default = {};
> +      type = types.submodule {
> +
> +        options = {
> +          saved_state = mkOption {
> +            default = "/run/sozu/state.json";
> +            type = types.str;

`types.file` doesn't exist, and `types.path` is not what I want here.
`types.str` has been chosen intentionally.
