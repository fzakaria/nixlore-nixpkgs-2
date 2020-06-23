From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/users-groups: do not check validity of special hashes
Date: Tue, 23 Jun 2020 15:26:58 +0000
Message-ID: <91238.c648237369@nixpkgs.nixlore.dev>
In-Reply-To: <91238@nixpkgs.nixlore.dev>
References: <91238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91238#issuecomment-648237369
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There are other commonly used schemes for hashedPassword. Personally, I set it to * for root, since hash prefixed with ! means the account is locked according to shadow(5). Different systems might support special sequences with even wilder semantics like !! or *NS*

What is the point of setting the hash to "!" when `null` is the default (and the `update-users-groups.pl` script locks users with "!" when the hash is `null`)? It's not a rhetoric question, I'm honestly asking.

If these special hashes are common I'll add exceptions, but to me it feel like an implementation detail that shouldn't leak to the NixOS configuration: the options `users.users` don't mention /etc/shadow anywhere.
