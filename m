From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Conduit
Date: Fri, 28 May 2021 12:41:53 +0000
Message-ID: <124435.rc641517866@nixpkgs.nixlore.dev>
In-Reply-To: <124435.patch.2aeea08ccb44@nixpkgs.nixlore.dev>
References: <124435@nixpkgs.nixlore.dev> <124435.patch.2aeea08ccb44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124435#discussion_r641517866
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/matrix-conduit.nix b/nixos/modules/services/misc/matrix-conduit.nix
> @@ -0,0 +1,233 @@
> [...]
> +                You should not join Matrix rooms without asking the admins first.
> +                We do not know whether Conduit is safe for general use yet, so you
> +                should assume there is some chance that it breaks rooms permanently
> +                for all participating users. We are not aware of such a bug today,
> +                but we would like to do more testing.
> +              '';
> +            };
> +            global.allow_jaeger = mkOption {

I think RFC 42 states that this pattern should primarily be used for configuration options that are very commonly set. Of course the line between important and less important options is not clear cut, but I'd argue that you could remove at least `allow_jaeger`, `max_request_size` and maybe also `trusted_servers` and `address`
