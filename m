From: "lloeki" <lloeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Support for Apple Silicon (aarch64-darwin)
Date: Sat, 19 Jun 2021 18:35:24 +0000
Message-ID: <95903.c864447255@nixpkgs.nixlore.dev>
In-Reply-To: <95903@nixpkgs.nixlore.dev>
References: <95903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95903#issuecomment-864447255
X-GitHub-Login: lloeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's an interesting [thread on nix-darwin](https://github.com/LnL7/nix-darwin/issues/334), but here's what I did with only nixpkgs:

First stage, being able to popping a `nix-shell` with arm64 derivations quite easily:
```
$ sh <(curl -L https://nixos.org/nix/install) --daemon  # install as usual
$ cat /etc/nix/nix.conf                                 # add extra-platforms

build-users-group = nixbld
extra-platforms = x86_64-darwin aarch64-darwin
$ cat shell.nix
{
  pkgs ? import <nixpkgs> { localSystem = "aarch64-darwin"; },
}:
let
  ruby = pkgs.ruby_3_0;
in pkgs.mkShell {
  buildInputs = [
    pkgs.openssl
    ruby
  ];
}
$ nix-shell
nix$ which ruby
/nix/store/sc54smx4gqa80nxwpfvpxfw8slh7fgyd-ruby-3.0.1/bin/ruby
nix$ file $(which ruby)
/nix/store/sc54smx4gqa80nxwpfvpxfw8slh7fgyd-ruby-3.0.1/bin/ruby: Mach-O 64-bit executable arm64
```
But I'd rather be arm64 by default and fill in the blanks with x86_64 on a case by case basis with an additional `pkgs_x86_64 ? import <nixpkgs> { localSystem = "x86_64-darwin"; },` in `shell.nix`, like this:
```
{
  pkgs ? import <nixpkgs> { localSystem = "aarch64-darwin"; },
  pkgs_x86_64 ? import <nixpkgs> { localSystem = "x86_64-darwin"; },
}:
let
  ruby = pkgs.ruby_3_0;
in pkgs.mkShell {
  buildInputs = [
    pkgs.openssl
    ruby
    pkgs_x86_64.shellcheck
  ];
}
```
So, let's pivot into arm64 by default:
```
$ sudo su -l
# cat /etc/nix/nix.conf 
build-users-group = nixbld
system = aarch64-darwin
extra-platforms = x86_64-darwin aarch64-darwin
#  launchctl unload /Library/LaunchDaemons/org.nixos.nix-daemon.plist
#  launchctl load /Library/LaunchDaemons/org.nixos.nix-daemon.plist
# nix-env -iA nixpkgs.nix
replacing old 'nix-2.3.12'
installing 'nix-2.3.12'
-----8<------
# file $(which nix-shell)
/var/root/.nix-profile/bin/nix-shell: Mach-O 64-bit executable arm64
# file /nix/var/nix/profiles/default/bin/nix-daemon
/nix/var/nix/profiles/default/bin/nix-daemon: Mach-O 64-bit executable arm64
# launchctl unload /Library/LaunchDaemons/org.nixos.nix-daemon.plist
# launchctl load /Library/LaunchDaemons/org.nixos.nix-daemon.plist
```
I'm a Nix beginner so I don't know if this is sensible, but it seems to work fine for me.

From there I think I can remove `system = aarch64-darwin` from `/etc/nix/nix.conf`, but everything seems alright nonetheless.
