From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild: Reexec when using flakes
Date: Wed, 30 Mar 2022 23:13:21 +0000
Message-ID: <153981.c1083738935@nixpkgs.nixlore.dev>
In-Reply-To: <153981@nixpkgs.nixlore.dev>
References: <153981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153981#issuecomment-1083738935
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was a mistake on my part when I refactored from using `jq` to not using it, as the `runCmd nix build` is no longer part of the `if p=$(...)` which should catch any build errors.

Wrapping this command with an `if` should allow it to continue to run, even when we can't build `nixos-rebuild`.

I'm not too familiar with cross compilation, does anyone know what the command to build `nixos-rebuild` from a `nixosConfiguration` would be?
