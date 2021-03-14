From: "Patagonicus" <Patagonicus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [20.09] nixos/acme regression: chown: Operation not permitted
Date: Sun, 14 Mar 2021 08:40:27 +0000
Message-ID: <115976.c798870030@nixpkgs.nixlore.dev>
In-Reply-To: <115976@nixpkgs.nixlore.dev>
References: <115976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115976#issuecomment-798870030
X-GitHub-Login: Patagonicus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I stumbled upon this today. I'm slightly confused: Why does the module need ownership of `${data.webroot}/.well-known`? Shouldn't ownership of `${data.webroot}/.well-known/acme-challenge` be enough?

I had the ownership of the acme-challenge directory correct, but .well-known was owned by root, so it broke for me. But my understanding of the challenge is that it should only write/delete files in the acme-challenge subdirectory.
