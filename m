From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-install: only mount if root
Date: Tue, 17 Jan 2023 13:05:20 +0000
Message-ID: <211218.c1385395160@nixpkgs.nixlore.dev>
In-Reply-To: <211218@nixpkgs.nixlore.dev>
References: <211218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211218#issuecomment-1385395160
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uhm, if `nixos-install` is expected to work as non-root this needs to be done in an unshared namespace.
I just tried and it seems to work inside a `unshare -mr`.
