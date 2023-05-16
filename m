From: "smufa" <smufa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Distrobox and GUI apps
Date: Tue, 16 May 2023 16:10:38 +0000
Message-ID: <208817.c1549967931@nixpkgs.nixlore.dev>
In-Reply-To: <208817@nixpkgs.nixlore.dev>
References: <208817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208817#issuecomment-1549967931
X-GitHub-Login: smufa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You should add 
```
environment.shellInit = ''
    [ -n "$DISPLAY" ] && xhost +si:localuser:$USER || true
  '';
```
to configuration.nix
