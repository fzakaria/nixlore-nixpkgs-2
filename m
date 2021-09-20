From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-docs: improved the installation instructions of Pleroma
Date: Mon, 20 Sep 2021 08:59:09 +0000
Message-ID: <138281.rc711987755@nixpkgs.nixlore.dev>
In-Reply-To: <138281.rc711593582@nixpkgs.nixlore.dev>
References: <138281@nixpkgs.nixlore.dev> <138281.rc711593582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138281#discussion_r711987755
X-GitHub-Login: picnoir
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

> Some services have an option to enable nginx that gives you common defaults.

We're not doing that on purpose. Half a decade of NixOS taught me the hard way it's usually not a good idea to perform some web-server autoconf magic in NixPkgs.

1. It's really hard to come up with a desirable default web conf. The webserver conf **heavily** depends on the deployment itself. As a end user, before using a module trying to configure your webserver, you'll have to answer some common questions such as "is the module doing some letsencrypt magic?" "Is this magic compatible with my current acme provisionning?" "I am using a different webserver, is this module going to break my overall config by making something listening to 443?". To answer that, you **have** to read the module definition. Which makes the module abstraction moot IMHO. It's fine to do that in your downstream Nix distribution, but it's not fine to do that in NixOS, we want to keep the distribution reasonably generic.
2. In this particular use case, we rely on some `extraConfig` options, specified as pure strings. Meaning you'll de-facto prevent the end-user to override these operations. Until the Nginx module adopts a RFC42-like style, we won't be able to provide a default Nginx conf for pleroma.
