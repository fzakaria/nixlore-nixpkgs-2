From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nix run ...` error: unfree license, but no option to allow unfree
Date: Fri, 15 Jan 2021 02:45:55 +0000
Message-ID: <109421.c760608607@nixpkgs.nixlore.dev>
In-Reply-To: <109421@nixpkgs.nixlore.dev>
References: <109421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109421#issuecomment-760608607
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think you just posted the answer to your own question. It's in the output you are getting. It explains exactly what is going on:


a) **For nixos-rebuild** you can set
  { nixpkgs.config.allowUnfree = true; }
**in configuration.nix** to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or **any other Nix command** you can add
  { allowUnfree = true; }
to **~/.config/nixpkgs/config.nix.**
