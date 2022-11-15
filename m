From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/security/wrappers: simplifications and a fix for #98863
Date: Tue, 15 Nov 2022 16:45:21 +0000
Message-ID: <199599.c1315586423@nixpkgs.nixlore.dev>
In-Reply-To: <199599@nixpkgs.nixlore.dev>
References: <199599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199599#issuecomment-1315586423
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding tmpfs, I've found out the restriction to the "trusted" namespace is completely artificial: it's supposed to prevent a DoS attack from an unprivileged user attaching many large attributes to files on /tmp. The motivation seems very weak to me, if we agree on this we could remove the restriction with a trivial patch and continue with the xattr implementation.
