From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix-daemon: Ensure continued availability of daemon socket
Date: Sun, 20 Feb 2022 15:29:09 +0000
Message-ID: <161059.c1046262374@nixpkgs.nixlore.dev>
In-Reply-To: <161059@nixpkgs.nixlore.dev>
References: <161059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161059#issuecomment-1046262374
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@arianvp No, `.socket` triggers the `.service` unit and buffers until the `.service` unit is activated. We are not accidentially restarting sockets because that got reverted: https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/system/activation/switch-to-configuration.pl#L313
