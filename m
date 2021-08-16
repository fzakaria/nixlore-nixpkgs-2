From: "massimo-zaniboni" <massimo-zaniboni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] docs: Improved the installation instructions of the Pleroma service
Date: Mon, 16 Aug 2021 18:04:38 +0000
Message-ID: <134257.rc689748865@nixpkgs.nixlore.dev>
In-Reply-To: <134257.rc689652618@nixpkgs.nixlore.dev>
References: <134257@nixpkgs.nixlore.dev> <134257.rc689652618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134257#discussion_r689748865
X-GitHub-Login: massimo-zaniboni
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

I have no time to code and test the ``services.pleroma.nginx.enable = true;`` but inspired from your link and from the configuration I'm using in production, I improved the Nginx configuration. In particular ``etags`` is very important for caching images and similar content, and it is probably mandatory on a Pleroma server.
