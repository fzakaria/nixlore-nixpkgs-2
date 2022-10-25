From: "shyim" <shyim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coder: fix web frontend building
Date: Tue, 25 Oct 2022 10:46:22 +0000
Message-ID: <197613.rc1004319178@nixpkgs.nixlore.dev>
In-Reply-To: <197613.rc1003821615@nixpkgs.nixlore.dev>
References: <197613@nixpkgs.nixlore.dev> <197613.rc1003821615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197613#discussion_r1004319178
X-GitHub-Login: shyim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/coder.nix b/nixos/modules/services/web-apps/coder.nix
> @@ -0,0 +1,165 @@
> [...]
> +        CODER_ADDRESS = cfg.listenAddress;
> +        CODER_TLS_ENABLE = optionalString (cfg.tlsCert != null) "1";
> +        CODER_TLS_CERT_FILE = cfg.tlsCert;
> +        CODER_TLS_KEY_FILE = cfg.tlsKey;
> +      };
> +
> +      serviceConfig = {
> +        Type = "notify";

The given service from that project have notify in their systemd service: https://github.com/coder/coder/blob/main/coder.service#L11

What would you suggest?
