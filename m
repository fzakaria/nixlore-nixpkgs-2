From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Partial revert of #76542's strict hostname checks
Date: Wed, 29 Jul 2020 11:10:56 +0000
Message-ID: <94022.c665601705@nixpkgs.nixlore.dev>
In-Reply-To: <94022@nixpkgs.nixlore.dev>
References: <94022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94022#issuecomment-665601705
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Avahi for example fails to run with an error message if `config.networking.hostName` is a FQDN (and `services.avahi.hostName` and `services.avahi.domainName` need to be set to prevent this).

In general, supporting both things increases complexity, having the FQDN is discouraged, and I don't see much reason to just revert this.
