From: "moonpiedumplings" <moonpiedumplings@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: quarto does not work with vscode visual editor mode
Date: Mon, 15 Jan 2024 13:00:41 +0000
Message-ID: <256074.c1892134999@nixpkgs.nixlore.dev>
In-Reply-To: <256074@nixpkgs.nixlore.dev>
References: <256074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/256074#issuecomment-1892134999
X-GitHub-Login: moonpiedumplings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's a workaround, although it doesn't follow nix best practices (it uses the version of pandoc that quarto provides in their binary tarball, rather than the pandoc in the nix store).

I updated the shell.nix with this fix: <https://github.com/moonpiedumplings/moonpiedumplings.github.io/blob/360099c65a0b7b403dd8e7cb7c5eba8925345520/shell.nix>

The fix is just an override that includes the pandoc binary in the package, plus an environment variable to ensure that it is using the correct pandoc binary.

Compare the override to the original package: <https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/development/libraries/quarto/default.nix>

With this, I am able to use quarto visual mode again.
