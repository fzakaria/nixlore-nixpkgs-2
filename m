From: "massimo-zaniboni" <massimo-zaniboni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] docs: Improved the installation instructions of the Pleroma service
Date: Mon, 16 Aug 2021 15:25:53 +0000
Message-ID: <134257.rc689636152@nixpkgs.nixlore.dev>
In-Reply-To: <134257.rc689295683@nixpkgs.nixlore.dev>
References: <134257@nixpkgs.nixlore.dev> <134257.rc689295683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134257#discussion_r689636152
X-GitHub-Login: massimo-zaniboni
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

Ops! I miss interpreted the section of NixOS manual about ACME/Let's Encrypt https://nixos.org/manual/nixos/stable/index.html#module-security-acme-configuring . I thought this setting was mandatory. Instead it suffices a lot less!!!

I fixed this on my server, and tested creating new domains and it works. So I committed a simpler and safer version.
