From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wally-cli hangs and makes keyboard unresponsive
Date: Sun, 31 Jan 2021 01:07:26 +0000
Message-ID: <111199.c770307728@nixpkgs.nixlore.dev>
In-Reply-To: <111199@nixpkgs.nixlore.dev>
References: <111199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111199#issuecomment-770307728
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi! First off, are you using the ZSA udev rules? Make sure you have something like this in your NixOS configuration.nix:
```nix
{
services.udev.packages = with pkgs; [ zsa-udev-rules ];
}
```
