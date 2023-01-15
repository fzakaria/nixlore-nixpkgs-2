From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: acme.defaults.dnsProvider is not actually used as a default
Date: Sun, 15 Jan 2023 22:22:47 +0000
Message-ID: <210807.c1383268895@nixpkgs.nixlore.dev>
In-Reply-To: <210807@nixpkgs.nixlore.dev>
References: <210807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/210807#issuecomment-1383268895
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just above the quoted text in your first comment is the `hasRoot` definition https://github.com/NixOS/nixpkgs/blob/a83ed85c14fcf242653df6f4b0974b7e1c73c6c6/nixos/modules/services/web-servers/nginx/default.nix#L989-L995

In nginx' vhost options, there is a default set for the `acmeRoot` https://github.com/NixOS/nixpkgs/blob/1cb8b4a401a3dbd952c4aff24441d5afa6d52335/nixos/modules/services/web-servers/nginx/vhost-options.nix#L87-L89


As you discovered, this means that without explicitly setting `acmeRoot` to null, `security.acme.defaults` won't be inherited. The way this works is based on the fact [optionDefaults have a priority of 1500](https://github.com/NixOS/nixpkgs/blob/master/lib/modules.nix#L904) and thus the priority of 2000 conditionally applied here means that the [default in the acme module](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/security/acme/default.nix#L538) (aka the value in security.acme.defaults) will be used instead.

I believe this issue hasn't popped up before because people usually either use HTTP-01 for single domains with the default acmeRoot or use DNS-01 wildcard certs which require setting `useAcmeHost` on the vhost anyway. Your use case appears DNS-01 but not with wildcard certificates.

We can't change default behaviour, certainly we cannot remove the default value for `acmeRoot`, so the best bet here would be documenting this behaviour in the manual so that people understand why it happens without knowing the priority of default options and all the other complexity happening here.
