From: "lloeki" <lloeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/71] Native support for Apple Silicon
Date: Tue, 27 Apr 2021 09:04:44 +0000
Message-ID: <105026.c827445706@nixpkgs.nixlore.dev>
In-Reply-To: <105026@nixpkgs.nixlore.dev>
References: <105026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105026#issuecomment-827445706
X-GitHub-Login: lloeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, I tried following these [two](https://github.com/NixOS/nixpkgs/pull/105026#issuecomment-819585042) [comments](https://github.com/NixOS/nixpkgs/pull/105026#issuecomment-820016000) on a M1 Mini but I still end up with x86_64-darwin builds through and through (starting with the early c-ares). Although I'm new to nixpkgs the comments made sense to me, so I must be missing a simple step but I really can't tell what it could be.
```bash
# install CLT
xcode-select --install
# install x86_64 under rosetta
sh <(curl -L https://nixos.org/nix/install) --daemon --darwin-use-unencrypted-nix-store-volume
# add the platforms
echo "extra-platforms = x86_64-darwin aarch64-darwin" | sudo tee -a /etc/nix/nix.conf
# restart nix daemon (not sure when /etc/nix/nix.conf is picked up)
sudo launchctl unload /Library/LaunchDaemons/org.nixos.nix-daemon.plist 
sudo launchctl load /Library/LaunchDaemons/org.nixos.nix-daemon.plist 
# clone repo straight into branch
git clone https://github.com/thefloweringash/nixpkgs -b apple-silicon github.com/thefloweringash/nixpkgs
cd github.com/thefloweringash/nixpkgs
git branch # should be apple-silicon
# get full path into a var to save some typing
nixpkgs_aarch64_darwin="$PWD"
# verify the var is picked up
echo nix-shell --argstr system aarch64-darwin -I nixpkgs="$nixpkgs_aarch64_darwin" -p nix-info
# build everything up to nix-info
nix-shell --argstr system aarch64-darwin -I nixpkgs="$nixpkgs_aarch64_darwin" -p nix-info
# within nix-shell, this outputs x86_64-darwin
nix-info
# within nix-shell, this outputs x86_64 as well
name -a
# within nix-shell, gives /nix/store/dgz7a2l71hcm43zjvl09b3ipwv8mrmh9-bash-interactive-4.4-p23/bin/bash
which bash
# within nix-shell, gives Mach-O 64-bit executable x86_64
file /nix/store/dgz7a2l71hcm43zjvl09b3ipwv8mrmh9-bash-interactive-4.4-p23/bin/bash
```
Full `nix-info` output within the above `nix-shell` (where I'm wondering about the `nixpkgs` value, shouldn't it be pointing to the repo?):
```
system: "x86_64-darwin", multi-user?: yes, version: nix-env (Nix) 2.3.10, channels(root): "nixpkgs-21.05pre284073.abb55ca1315", nixpkgs: /nix/var/nix/profiles/per-user/root/channels/nixpkgs
```
