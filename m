From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Inkscape crashes when I save or open a file
Date: Sun, 28 Jan 2024 00:21:40 +0000
Message-ID: <249616.c1913383398@nixpkgs.nixlore.dev>
In-Reply-To: <249616@nixpkgs.nixlore.dev>
References: <249616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249616#issuecomment-1913383398
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am unable to reproduce. Could you please `NIX_DEBUG_INFO_DIRS=$(nix-build '<nixpkgs>' --no-out-link -A gtk3.debug)/lib/debug:$(nix-build '<nixpkgs>' --no-out-link -A glib.debug)/lib/debug coredumpctl gdb` and then `bt` for a more useful trace?

Also, can you please try with Inkscape from nixos-unstable? It might have been resolved by GTK 3.24.39 but that still did not get to stable branch https://nixpk.gs/pr-tracker.html?pr=280104

And looks like there is an upstream report of the same crash: https://gitlab.com/inkscape/inbox/-/issues/9843
