From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wireguard: `-post-stop` command not found if publicKey has "\n".
Date: Fri, 21 May 2021 13:15:06 +0000
Message-ID: <119312.c845942267@nixpkgs.nixlore.dev>
In-Reply-To: <119312@nixpkgs.nixlore.dev>
References: <119312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119312#issuecomment-845942267
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm. well it should be OK I guess. I thought str would not allow newlines.
However a option could be to add `\n` to this https://github.com/NixOS/nixpkgs/blob/nixos-20.09/nixos/modules/services/networking/wireguard.nix#L261-L264 :) Or assert a error if it contains newlines, so that it does not fail silently.
