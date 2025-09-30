From: "hedefalk" <hedefalk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fetching paths from cache.nixos.org can get 'stuck'
Date: Tue, 30 Sep 2025 13:35:20 +0000
Message-ID: <160289.c3352206728@nixpkgs.nixlore.dev>
In-Reply-To: <160289@nixpkgs.nixlore.dev>
References: <160289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160289#issuecomment-3352206728
X-GitHub-Login: hedefalk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Happened to me today. mac with nix-darwin. Stuck at:

```
sudo nix run nix-darwin/nix-darwin-25.05#darwin-rebuild -- switch --flake path:$HOME/dotfiles/#$(scutil --get LocalHostName)
warning: $HOME ('/Users/viktor') is not owned by you, falling back to the one defined in the 'passwd' file ('/var/root')
building the system configuration...
error: interrupted by the user
```

Thought it was the café wifi network so went home. Then same at home so `sudo pkill -9 nix-daemon` and then all was fine.
