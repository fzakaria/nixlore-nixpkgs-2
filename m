From: "booklearner" <booklearner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/alps: add hardening, extensible options, test
Date: Thu, 17 Nov 2022 16:29:17 +0000
Message-ID: <201521.rc1025421415@nixpkgs.nixlore.dev>
In-Reply-To: <201521.patch.9820effbbaed@nixpkgs.nixlore.dev>
References: <201521@nixpkgs.nixlore.dev> <201521.patch.9820effbbaed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201521#discussion_r1025421415
X-GitHub-Login: booklearner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/alps.nix b/nixos/tests/alps.nix
> @@ -0,0 +1,104 @@
> [...]
> +      imports = [ ./common/user-account.nix ];
> +      security.pki.certificateFiles = [
> +        certs.ca.cert
> +      ];
> +      networking.extraHosts = ''
> +        127.0.0.1 ${domain}
> +      '';
> +      networking.firewall.allowedTCPPorts = [ 25 465 993 ];

I realize this is just the test but do we need to allow port `25` here? AFAIK we're using smtps and only using `465`
