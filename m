From: "puckipedia" <puckipedia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Jibri module
Date: Wed, 29 Sep 2021 18:20:39 +0000
Message-ID: <139948.rc718775039@nixpkgs.nixlore.dev>
In-Reply-To: <139948.patch.867000fbcee0@nixpkgs.nixlore.dev>
References: <139948@nixpkgs.nixlore.dev> <139948.patch.867000fbcee0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139948#discussion_r718775039
X-GitHub-Login: puckipedia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/jibri/default.nix b/nixos/modules/services/networking/jibri/default.nix
> @@ -0,0 +1,334 @@
> [...]
> +    else builtins.toJSON x;
> +
> +  # We're passing passwords in environment variables that have names generated
> +  # from an attribute name, which may not be a valid bash identifier.
> +  toVarName = s: "XMPP_PASSWORD_" + stringAsChars (c: if builtins.match "[A-Za-z0-9]" c != null then c else "_") s;
> +
> +  defaultJibriConfig = {
> +    id = "";

https://github.com/jitsi/jibri/blob/9871ba137cb759d22d31e5e1f7cfade8e8b4ca65/src/main/resources/reference.conf#L2-L4 suggests this will eventually(TM) change to require an ID at some point.
