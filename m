From: "wahjava" <wahjava@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/unbound: add settings option, deprecate extraConfig
Date: Thu, 05 Nov 2020 19:41:15 +0000
Message-ID: <89572.rc518319181@nixpkgs.nixlore.dev>
In-Reply-To: <89572.rc491344584@nixpkgs.nixlore.dev>
References: <89572@nixpkgs.nixlore.dev> <89572.rc491344584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89572#discussion_r518319181
X-GitHub-Login: wahjava
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/unbound.nix b/nixos/modules/services/networking/unbound.nix
> @@ -84,31 +71,110 @@ in
> [...]
> +      server = {
> +        directory = mkDefault cfg.stateDir;
> +        username = cfg.user;
> +        chroot = cfg.stateDir;
> +        pidfile = ''""'';
> +        interface = mkDefault ([ "127.0.0.1" ] ++ (optional config.networking.enableIPv6 "::1"));
> +        access-control = mkDefault ([ "127.0.0.0/8 allow" ] ++ (optional config.networking.enableIPv6 "::1/128 allow"));
> +        auto-trust-anchor-file = mkIf cfg.enableRootTrustAnchor rootTrustAnchorFile;

> I don't know of other modules but I'd advise to use `security.pki.certificateFiles`. This option contains `cacert` by default but also allows users to blacklist untrusted CA or add custom certificates.

Or should one use `/etc/ssl/certs/ca-certificates.crt` which as per `configuration.nix(5)` is supposed to contain the output CA bundle:

       security.pki.certificateFiles
           A list of files containing trusted root certificates in PEM format. These are concatenated to form /etc/ssl/certs/ca-certificates.crt, which is used by many
           programs that use OpenSSL, such as curl and git.
