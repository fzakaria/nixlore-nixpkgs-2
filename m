From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] docs: Improved the installation instructions of the Pleroma service
Date: Mon, 16 Aug 2021 15:46:09 +0000
Message-ID: <134257.rc689652618@nixpkgs.nixlore.dev>
In-Reply-To: <134257.patch.fc26a8135e71@nixpkgs.nixlore.dev>
References: <134257@nixpkgs.nixlore.dev> <134257.patch.fc26a8135e71@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134257#discussion_r689652618
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/pleroma.xml b/nixos/modules/services/networking/pleroma.xml
> @@ -4,129 +4,174 @@
> [...]
> +  </para>
> + </section>
> + <section xml:id="module-services-pleroma-nginx">
> +  <title>Configuring Nginx</title>
> +  <para>In this configuration, Pleroma is listening only on the local port 4000. Nginx can be configured as a Reverse Proxy, for forwarding requests from public ports to the Pleroma service. This is an example of configuration, using
> +<link xlink:href="https://letsencrypt.org/">Let's Encrypt</link> for the TLS certificates
> +<programlisting>
> +security.acme = {

if you are interested, instead of documenting those, a PR could be done about changing the nixos module and add a configuration `services.plerorma.nging.enable = true;` that would enable all of those settings.
this is exactly what is done here https://github.com/NixOS/nixpkgs/blob/8284fc30c84ea47e63209d1a892aca1dfcd6bdf3/nixos/modules/services/web-apps/discourse.nix#L772
I understand that this is a little more involved, so no worries if you want to address this in a separate PR or not address this at all (both are completely fine with me).
