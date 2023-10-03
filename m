From: "AKarbas" <AKarbas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jupyter: Broken, Schema not found
Date: Tue, 03 Oct 2023 20:00:44 +0000
Message-ID: <255923.c1745638535@nixpkgs.nixlore.dev>
In-Reply-To: <255923@nixpkgs.nixlore.dev>
References: <255923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/255923#issuecomment-1745638535
X-GitHub-Login: AKarbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same with python311
```bash
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 22.5.0, macOS 13.4.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.18.0`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`

❯ for chan in nixos nixpkgs; do
  printf "%s: %s\n" $chan $(nix-instantiate --eval --expr "(import <$chan> {}).lib.version" 2>/dev/null);
done
nixos:
nixpkgs: "23.11pre527787.e12483116b3b"

❯ nix-env --query --installed | cat
age-1.1.1
bat-0.23.0
bazelisk-1.18.0
btop-1.2.13
direnv-2.32.3
fzf-0.42.0
go-1.20.8
htop-3.2.2
hugo-0.118.2
jq-1.6
oh-my-zsh-2023-06-26
pure-prompt-1.22.0
python3-3.11.4
python3.11-ipython-8.11.0
python3.11-jupyter-contrib-core-0.4.2
python3.11-jupyter-core-5.2.0
python3.11-jupyterlab-4.0.3
python3.11-matplotlib-3.7.2
python3.11-notebook-7.0.2
python3.11-numpy-1.25.1
python3.11-pandas-2.0.3
python3.11-pip-23.2.1
python3.11-scipy-1.11.2
python3.11-setuptools-68.0.0
restic-0.16.0
ripgrep-13.0.0
texlive-combined-full-2022-final
tree-2.1.1
wget-1.21.4
yq-3.2.3
zsh-autocomplete-23.05.24
zsh-fast-syntax-highlighting-1.55
zsh-fzf-tab-unstable-2023-06-11
zsh-you-should-use-1.7.3
zsh-z-unstable-2021-02-15
```
