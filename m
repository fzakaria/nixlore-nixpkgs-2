From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/users-groups: do not check validity of special hashes
Date: Tue, 23 Jun 2020 17:26:37 +0000
Message-ID: <91238.c648304667@nixpkgs.nixlore.dev>
In-Reply-To: <91238@nixpkgs.nixlore.dev>
References: <91238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91238#issuecomment-648304667
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What is the point of setting the hash to "!" when `null` is the default (and the `update-users-groups.pl` script locks users with "!" when the hash is `null`)? It's not a rhetoric question, I'm honestly asking.

I did not know that before reviewing the code. I would expect `null` to map to empty string (i.e. no password) so I set the hash to `*`. Also reading the `shadow(5)`, using `*` makes more sense to me than `!`.

> If these special hashes are common I'll add exceptions, but to me it feel like an implementation detail that shouldn't leak to the NixOS configuration: the options `users.users` don't mention /etc/shadow anywhere.

Yeah, this it a personal preference. Sometimes I like it when NixOS modules map directly to UNIX concepts and do not add much special logic. Especially, if I was familiar with the config before switching to NixOS.
