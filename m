From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/unifi-poller: add unifi-poller service
Date: Sun, 23 Aug 2020 15:10:36 +0000
Message-ID: <95994.rc475230734@nixpkgs.nixlore.dev>
In-Reply-To: <95994.patch.6d9305ec9483@nixpkgs.nixlore.dev>
References: <95994@nixpkgs.nixlore.dev> <95994.patch.6d9305ec9483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95994#discussion_r475230734
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/unifi-poller.nix b/nixos/modules/services/monitoring/unifi-poller.nix
> @@ -0,0 +1,128 @@
> [...]
> +        example = "https://127.0.0.1:8443";
> +      };
> +      username = mkOption {
> +        type = types.str;
> +        description = "Username used to access the unifi controller. The user needs read access.";
> +        example = "unifipoller";
> +      };
> +      passwordFile = mkOption {

Unfortunately this is almost no safer than storing a password in the nix store because of `DynamicUser`...
