From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kitty: 0.23.1 -> 0.24.1
Date: Thu, 27 Jan 2022 20:06:39 +0000
Message-ID: <153999.c1023595117@nixpkgs.nixlore.dev>
In-Reply-To: <153999@nixpkgs.nixlore.dev>
References: <153999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153999#issuecomment-1023595117
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


If you guys are curious about  zsh shell integration (something I've wanted for a long time), add this to your .zshrc :
```
if [[ -n $KITTY_INSTALLATION_DIR ]]; then
  export KITTY_SHELL_INTEGRATION="enabled"
  autoload -Uz -- "$KITTY_INSTALLATION_DIR"/shell-integration/zsh/kitty-integration
  kitty-integration
  unfunction kitty-integration
fi
```
ctrl+shift+g opens last block in pager: magical ! Thanks for packaging this new version
