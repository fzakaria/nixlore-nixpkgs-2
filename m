From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/users-groups: do not check validity of special hashes
Date: Tue, 23 Jun 2020 14:42:24 +0000
Message-ID: <91238.r435840007@nixpkgs.nixlore.dev>
In-Reply-To: <91238@nixpkgs.nixlore.dev>
References: <91238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91238#pullrequestreview-435840007
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. We should definitely add an assertion that `hashedPassword` cannot contain `:` since that will definitely break the shadowfile as reported in #12008
2. There are other commonly used schemes for `hashedPassword`. Personally, I set it to `*` for root, since hash prefixed with `!` means the account is locked according to [`shadow(5)`](https://linux.die.net/man/5/shadow). Different systems might support special sequences with even wilder semantics like `!!` or `*NS*` https://unix.stackexchange.com/questions/252016/difference-between-vs-vs-in-etc-shadow
