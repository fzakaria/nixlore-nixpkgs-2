From: "jsimonetti" <jsimonetti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/security/acme: Add DNS resolver option
Date: Wed, 07 Oct 2020 13:03:37 +0000
Message-ID: <99948.c704920832@nixpkgs.nixlore.dev>
In-Reply-To: <99948@nixpkgs.nixlore.dev>
References: <99948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99948#issuecomment-704920832
X-GitHub-Login: jsimonetti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @andir 
I encountered this when using DNS-01 with cloudflare as the DNS provider. If I did not use their 1.1.1.1 server as resolver, the request for the challenge would fail on the letsencrypt end. I only recently changed from a docker based setup to using the acme nix module.
I have seen this same behaviour on the docker setup I had and other linux machines too and adding the specific option resolved it there also. This leads me to believe it has something to do with the DNS propagation being slow either with letsencrypt or cloudflare and nothing with the module itself.

I can't really comment on the unbound issue, as I do not use that.
