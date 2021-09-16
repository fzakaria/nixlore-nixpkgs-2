From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Provide NSS modules globally, make nscd unnecessary
Date: Thu, 16 Sep 2021 20:05:15 +0000
Message-ID: <138178.c921207320@nixpkgs.nixlore.dev>
In-Reply-To: <138178@nixpkgs.nixlore.dev>
References: <138178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138178#issuecomment-921207320
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Awesome! I'd love to see the /run/foo path baked into glibc - this is kinda because it feels more elegant than trying to make sure LD_LIBRARY_PATH is set everywhere, but also because it forces a rebuild of all the applications from the nixpkgs set so we're less likely to see weird transient breakages when nscd is disabled and those modules stop being respected.

I'm trying to think of situations that that would break, but the only ones I can really come up with are people building incredibly minimal containers without using NixOS, in which case they probably wouldn't be running nscd anyway and so wouldn't have benefitted previously anyway.
