From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tmux broken on macOS
Date: Sun, 21 Jun 2020 17:07:47 +0000
Message-ID: <91185.c647155143@nixpkgs.nixlore.dev>
In-Reply-To: <91185@nixpkgs.nixlore.dev>
References: <91185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91185#issuecomment-647155143
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I remember this error, it comes from home-manager https://github.com/rycee/home-manager/blob/1f174f668109765183f96b43d56ee24ab02c1c05/modules/programs/tmux.nix#L306. 
You can set `secureSocket = false` as a workaround:
```nix
tmux = {
  enable = true;
  secureSocket = false;
};
```
Closing since it doesn't belong to nixpkgs

edit: home-manager issue https://github.com/rycee/home-manager/issues/1270
