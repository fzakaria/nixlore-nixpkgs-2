From: "Deric-W" <Deric-W@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/forgejo: cannot enable the dump service without its timer
Date: Mon, 14 Dec 2026 02:20:05 +0000
Message-ID: <598118.c7685435267@nixpkgs.nixlore.dev>
In-Reply-To: <598118@nixpkgs.nixlore.dev>
References: <598118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/598118#issuecomment-7685435267
X-GitHub-Login: Deric-W
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the service is a poor choice for anything other than a simple stand-alone backup solution, since its files can theoretically be deleted anytime by `systemd.tmpfiles`, which means that starting the service manually and then expecting a file to be present can break. In this case creating the service without a timer would make no sense.

But maybe I forgot a relevant use case which would require such a setup, the person who implemented the service (I think @emilylange ?) can probably judge that better.
