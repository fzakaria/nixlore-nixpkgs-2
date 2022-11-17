From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/alps: add hardening, extensible options, test
Date: Thu, 17 Nov 2022 16:46:35 +0000
Message-ID: <201521.rc1025441236@nixpkgs.nixlore.dev>
In-Reply-To: <201521.rc1025421415@nixpkgs.nixlore.dev>
References: <201521@nixpkgs.nixlore.dev> <201521.rc1025421415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201521#discussion_r1025441236
X-GitHub-Login: hmenke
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

Probably not, but it's common practice to open port 25 if there is a mail server running. Most other NixOS tests that use a mailserver also open port 25.
