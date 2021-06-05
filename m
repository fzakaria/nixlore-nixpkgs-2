From: "deviant" <deviant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/acme: Allow using lego's built-in web server
Date: Sat, 05 Jun 2021 04:04:19 +0000
Message-ID: <125256.rc645937243@nixpkgs.nixlore.dev>
In-Reply-To: <125256.rc643575196@nixpkgs.nixlore.dev>
References: <125256@nixpkgs.nixlore.dev> <125256.rc643575196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125256#discussion_r645937243
X-GitHub-Login: deviant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/acme.nix b/nixos/modules/security/acme.nix
> @@ -268,6 +269,8 @@ let
>              ${data.postRun}
>            fi
>          '');
> +      } // optionalAttrs (!useDns && data.webroot == null) {
> +        AmbientCapabilities = "CAP_NET_BIND_SERVICE";

(It's conditional now)
