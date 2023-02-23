From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/howdy: init
Date: Thu, 23 Feb 2023 18:52:22 +0000
Message-ID: <216245.rc1116118196@nixpkgs.nixlore.dev>
In-Reply-To: <216245.patch.beea11b99e0e@nixpkgs.nixlore.dev>
References: <216245@nixpkgs.nixlore.dev> <216245.patch.beea11b99e0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216245#discussion_r1116118196
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/linux-enable-ir-emitter.nix b/nixos/modules/services/misc/linux-enable-ir-emitter.nix
> @@ -0,0 +1,47 @@
> [...]
> +        description = mdDoc ''
> +          Package to use for the Linux Enable IR Emitter service.
> +        '';
> +      };
> +
> +      device = mkOption {
> +        type = types.lines;
> +        default = "video2";

(1) types.lines merges/joins multiple definitions -- shouldn't this be types.str (only one value allowed). (2) shouldn't the default be `/dev/...`? Or add an example showing fully working value?
