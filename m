From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/openconnect: Add NixOS module for declarative OpenConnect VPNs
Date: Sun, 27 Mar 2022 20:32:08 +0000
Message-ID: <165883.rc835958758@nixpkgs.nixlore.dev>
In-Reply-To: <165883.rc835910807@nixpkgs.nixlore.dev>
References: <165883@nixpkgs.nixlore.dev> <165883.rc835910807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165883#discussion_r835958758
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/openconnect.nix b/nixos/modules/services/networking/openconnect.nix
> @@ -0,0 +1,154 @@
> [...]
> +        example = ''
> +          # Set compression mode
> +          compression=stateless
> +
> +          no-http-keepalive
> +          no-dtls
> +        '';
> +        type = types.str;

You understand me correctly. It is a trade-off. We do something similar for the `mysql` module. `extraConfig` renders configuration useless from a programmers point of view: you can never introspect and use the value. Decent documentation goes a long way in explaining to the user how to use the module.
