From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-docs: improved the installation instructions of Pleroma
Date: Mon, 20 Sep 2021 12:49:08 +0000
Message-ID: <138281.rc712134272@nixpkgs.nixlore.dev>
In-Reply-To: <138281.rc711593582@nixpkgs.nixlore.dev>
References: <138281@nixpkgs.nixlore.dev> <138281.rc711593582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138281#discussion_r712134272
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/pleroma.xml b/nixos/modules/services/networking/pleroma.xml
> @@ -4,129 +4,185 @@
> [...]
> -   <para>In regard of the pleroma service configuration you also just generated, you'll need to split it in two parts. The "public" part, which do not contain any secrets and thus can be safely stored in the Nix store and its "private" counterpart containing some secrets (database password, endpoint secret key, salts, etc.).</para>
> +security.acme = {
> +  email = "root@example.net";
> +  acceptTerms = true;
> +};
> 
> -   <para>The public part will live in your NixOS machine configuration in the <link linkend="opt-services.pleroma.configs">services.pleroma.configs</link> option. However, it's up to you to upload the secret pleroma configuration to the path pointed by <link linkend="opt-services.pleroma.secretConfigFile">services.pleroma.secretConfigFile</link>. You can do that manually or rely on a third party tool such as <link xlink:href="https://github.com/DBCDK/morph">Morph</link> or <link xlink:href="https://github.com/NixOS/nixops">NixOps</link>.</para>
> +services.nginx = {

I'm happy with that decision.
I personally use caddy, and for caddy I feel it makes sense to have some defaults. I might find out the hard way that it's not a good idea :-)
I like your idea about RFC42 style for a reverse proxy config, I'll think about what it means for caddy.
