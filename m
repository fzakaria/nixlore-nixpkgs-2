From: "sumnerevans" <sumnerevans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] mjolnir: init at 1.1.20, nixos/mjolnir: init, nixos/pantalaimon: init
Date: Sun, 30 May 2021 14:22:15 +0000
Message-ID: <123896.rc642083748@nixpkgs.nixlore.dev>
In-Reply-To: <123896.patch.87ef832e49f9@nixpkgs.nixlore.dev>
References: <123896@nixpkgs.nixlore.dev> <123896.patch.87ef832e49f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123896#discussion_r642083748
X-GitHub-Login: sumnerevans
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

I'm not sure what the best way to do this is, but I think it's weird to have this option totally ignored when `pantalaimon` is enabled.
```suggestion
      default = if cfg.pantalaimon.enable then
        "http://${cfg.pantalaimon.options.listenAddress}:${toString cfg.pantalaimon.options.listenPort}"
      else
        "https://matrix.org";
      defaultText = ''
        if <literal>cfg.pantalaimon.enable</literal> is <literal>true</literal>, then the pantalaimon
        listen address and port. Otherwise, <literal>"htps://matrix.org"</literal>
      '';
      description = ''
        Where the homeserver is located (client-server URL).

        When using <literal>pantalaimon</literal>, this option will become the homeserver to which <literal>pantalaimon</literal> connects.
        The listen address of <literal>pantalaimon</literal> will become the <literal>homeserverUrl</literal> of <literal>pantalaimon</literal>.
      '';
```
