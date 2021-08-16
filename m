From: "massimo-zaniboni" <massimo-zaniboni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] docs: Improved the installation instructions of the Pleroma service
Date: Mon, 16 Aug 2021 15:22:07 +0000
Message-ID: <134257.rc689633066@nixpkgs.nixlore.dev>
In-Reply-To: <134257.rc689221731@nixpkgs.nixlore.dev>
References: <134257@nixpkgs.nixlore.dev> <134257.rc689221731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134257#discussion_r689633066
X-GitHub-Login: massimo-zaniboni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/pleroma.xml b/nixos/modules/services/networking/pleroma.xml
> @@ -4,129 +4,194 @@
> [...]
> +  configs = [
> +    ''
> +    import Config
> +
> +    config :pleroma, Pleroma.Web.Endpoint,
> +      url: [host: "pleroma.example.net", scheme: "https", port: 443],
> +      http: [ip: {127, 0, 0, 1}, port: 4000],
> +      secret_key_base: "SECRET",

To be fair these were not "secrets" but only place-holder strings, overriden by ``/var/lib/pleroma/secrets.exs`` real secrets. But you are right in any case, because it was not an optimal way to split secrets, so now I left secrets only on ``/var/lib/pleroma/secrets.exs``, and I used also a "fake-secret" for avoiding GitHub complaints about potentially exposed secrets. So I improved this part.
