From: "vobloeb" <vobloeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stdenv unpacker cannot unpack .nar, .nar.gz, nar.xz
Date: Thu, 09 Sep 2021 16:37:41 +0000
Message-ID: <136931.c916259844@nixpkgs.nixlore.dev>
In-Reply-To: <136931@nixpkgs.nixlore.dev>
References: <136931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136931#issuecomment-916259844
X-GitHub-Login: vobloeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That's because it's a minimal working example of usage outside the sandbox. You can replace the curl pipe by something else, such as a file redirect.

And what to replace `nix-store --restore` with to unpack nar content onto directory ?
`nix-store --restore` won't work in sandbox, and there is no `nar xf` akin to `tar xf`.

It would be interesting to release `nar` and `nix-hash` as small utilities independent on the big Nix.
They do not need neither Nix Store nor Nix Daemon not Nix Cache while could be useful in various places.
