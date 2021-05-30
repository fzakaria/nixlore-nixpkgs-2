From: "jojosch" <jojosch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] mjolnir: init at 1.1.20, nixos/mjolnir: init, nixos/pantalaimon: init
Date: Sun, 30 May 2021 15:50:26 +0000
Message-ID: <123896.rc642094863@nixpkgs.nixlore.dev>
In-Reply-To: <123896.rc642083748@nixpkgs.nixlore.dev>
References: <123896@nixpkgs.nixlore.dev> <123896.rc642083748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123896#discussion_r642094863
X-GitHub-Login: jojosch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/mjolnir.nix b/nixos/modules/services/matrix/mjolnir.nix
> @@ -0,0 +1,243 @@
> [...]
> +      type = types.str;
> +      default = "https://matrix.org";
> +      description = ''
> +        Where the homeserver is located (client-server URL).
> +
> +        When using <literal>pantalaimon</literal>, this option will become the homeserver to which <literal>pantalaimon</literal> connects.
> +        The listen address of <literal>pantalaimon</literal> will become the <literal>homeserverUrl</literal> of <literal>pantalaimon</literal>.
> +      '';

This option isn't ignored when `pantalaimon.enable == true`:

1. If `services.mjolnir.pantalaimon.enable == false`: just use the value as `homeserverUrl` in the mjolnir config. Don't care about pantalaimon.
2. If `services.mjolnir.pantalaimon.enable == true`: "copy" the value to `services.pantalaimon-headless."mjolnir".homeserver` and set `http://<pantalaimonListen>` as the new `homeserverUrl`.

Maybe a bit "magical" - I found a typo in the previous description (pantalaimon -> mjolnir in the last line, last &lt;literal&gt;), maybe now it's clearer.
