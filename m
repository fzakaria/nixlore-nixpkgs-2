From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] check nixos-container names for underscores
Date: Wed, 20 Mar 2024 09:41:30 +0000
Message-ID: <224666.c2009138297@nixpkgs.nixlore.dev>
In-Reply-To: <224666@nixpkgs.nixlore.dev>
References: <224666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224666#issuecomment-2009138297
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, systemd unit names themselves need to be escaped in some cases. There's a bunch of code doing that even in nixpkgs/nixos/.

Though I'm not sure there's other restrictions on container names themselves further down in nspawn (they need to be valid DNS names, plus maybe some other requirements).

Let's add the assertion for now, if someone really wants to be able to start containers with underscores in their name, they can add escaping and lift the restriction.
