From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Update public-inbox to 1.8.0 and add systemd services
Date: Fri, 23 Apr 2021 06:03:17 +0000
Message-ID: <104457.rc618958311@nixpkgs.nixlore.dev>
In-Reply-To: <104457.rc616148273@nixpkgs.nixlore.dev>
References: <104457@nixpkgs.nixlore.dev> <104457.rc616148273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104457#discussion_r618958311
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/public-inbox.nix b/nixos/modules/services/mail/public-inbox.nix
> @@ -0,0 +1,569 @@
> [...]
> +          requires = [ "public-inbox-init.service" ];
> +          serviceConfig = serviceConfig "httpd" // {
> +            ExecStart = escapeShellArgs (
> +              [ "${cfg.package}/bin/public-inbox-httpd" ] ++
> +              cfg.http.args ++
> +              [ (pkgs.writeText "public-inbox.psgi" ''
> +                #!${cfg.package.fullperl} -w
> +                use strict;

I would re-add it if you insist but here is why I removed it:
1. I see this as being a configuration to use `public-inbox`, not a derived work based upon `public-inbox`.
2. It hardly meets a sane [threshold of originality](https://en.wikipedia.org/wiki/Threshold_of_originality) as it's a textbook application of [Plack::Builder](https://metacpan.org/pod/Plack::Builder).
3. The code is not actually the same due to nix interpolations, hence the copyright would not be accurate.
