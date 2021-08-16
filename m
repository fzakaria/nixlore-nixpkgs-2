From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] docs: Improved the installation instructions of the Pleroma service
Date: Mon, 16 Aug 2021 07:24:46 +0000
Message-ID: <134257.rc689295683@nixpkgs.nixlore.dev>
In-Reply-To: <134257.patch.fc26a8135e71@nixpkgs.nixlore.dev>
References: <134257@nixpkgs.nixlore.dev> <134257.patch.fc26a8135e71@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134257#discussion_r689295683
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/pleroma.xml b/nixos/modules/services/networking/pleroma.xml
> @@ -4,129 +4,194 @@
> [...]
> +  # specific settings, and they will enter in conflict.
> +
> +  virtualHosts = {
> +    # Used for ACME certificate validations
> +
> +    "acmechallenge.example.net" = {
> +      # Catchall vhost, will redirect users to HTTPS for all vhosts
> +      serverAliases = [ "*.example.net" ];

Meh. Pleroma only requires a single vhost to operate. I don't see why you'd require a wildcard certificate just for this service.

Let's encourage users to use good security practices and only issue the certificate for the domain name we actually need.
