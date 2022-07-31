From: "bfredl" <bfredl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Installing vim plugins results in vim not reading the default configuration file
Date: Sun, 31 Jul 2022 21:20:49 +0000
Message-ID: <177375.c1200502540@nixpkgs.nixlore.dev>
In-Reply-To: <177375@nixpkgs.nixlore.dev>
References: <177375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177375#issuecomment-1200502540
X-GitHub-Login: bfredl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was lead here based on user reports, so I could be misunderstanding everything, but if I understand things correctly: the nix neovim package no longer load the default `$XDG_CONFIG_HOME/nvim/` configuration and packages. which means that when we are receiving bug reports from nix users we need to ask whether the user did or (would have) wanted to

[1] use the official neovim configuration by building neovim from source themselves or use _our_ binaries, which follow the documented behavour for loading configuration and packages, so they can follow standard tutorials and our standard support routines.
[2] use the nix binaries, at which point we need to redirect such users to a responsible nix maintainer as the distributed binaries does not no longer fulfill our documented behavior for basic elementary things, such as loading the users `init.lua` or standard path plugin packages.
