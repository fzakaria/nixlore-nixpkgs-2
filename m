From: "BerriJ" <BerriJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: command_not_found_handle needs to be rewritten for flakes
Date: Mon, 20 Apr 2026 20:20:55 +0000
Message-ID: <171054.c4284025620@nixpkgs.nixlore.dev>
In-Reply-To: <171054@nixpkgs.nixlore.dev>
References: <171054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171054#issuecomment-4284025620
X-GitHub-Login: BerriJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One problem with the above proposed fixes is that the command-not-found utility itself is not adjusted. So for example you'll get:

```sh
❯ rg
The program 'rg' is currently not installed. You can install it
by typing:
  nix-env -iA nixpkgs.ripgrep.out

Or run it once with:
  nix-shell -p ripgrep.out --run 'rg ...'
```
I probably don't need to explain why nix-env is problematic Idea (does that even work if you don't have channels on your system?). The second solution may work, depending on your configuration, but a better alternative would be to refomulate the message to something like:

```sh
❯ rg
The program 'rg' is currently not installed. You can use it by typing:

nix shell nixpkgs#ripgrep
```
