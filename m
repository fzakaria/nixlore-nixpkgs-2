From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hardware.video.hidpi.enable fails to set the console font early with systemd stage 1
Date: Thu, 12 May 2022 10:07:38 +0000
Message-ID: <172403.c1124807452@nixpkgs.nixlore.dev>
In-Reply-To: <172403@nixpkgs.nixlore.dev>
References: <172403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172403#issuecomment-1124807452
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Relevant code is probably that it sets `console.earlySetup = mkDefault true;`.

`systemd-vconsole-setup` should then properly set everything up if it can find its files in `/etc/kbd`: https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/config/console.nix#L154
