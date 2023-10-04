From: "edef1c" <edef1c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/security/wrappers: use musl rather than glibc and explicitly unset insecure env vars
Date: Wed, 04 Oct 2023 19:04:21 +0000
Message-ID: <259039.c1747475849@nixpkgs.nixlore.dev>
In-Reply-To: <259039@nixpkgs.nixlore.dev>
References: <259039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259039#issuecomment-1747475849
X-GitHub-Login: edef1c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What I also don't really like about this is that in the (admittedly unlikely) case an updated glibc adds more insecure environment variables, they must be added manually here as well.

That's definitely worth taking into consideration. We could grab sysdeps/generic/unsecvars.h from glibc and use that directly, rather than hardcoding the list here.
