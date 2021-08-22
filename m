From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bitwig Studio 4.0.1: can't open gtk file dialog
Date: Sun, 22 Aug 2021 07:09:22 +0000
Message-ID: <133554.c903224752@nixpkgs.nixlore.dev>
In-Reply-To: <133554@nixpkgs.nixlore.dev>
References: <133554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/133554#issuecomment-903224752
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The cause may be here: https://github.com/NixOS/nixpkgs/blob/4d81763c3bc5ee6276dd530967eeaf21151c4a2f/pkgs/applications/audio/bitwig-studio/bitwig-studio4.nix#L48-L59

We must not wrap `jspawnhelper`: https://github.com/NixOS/nixpkgs/blob/4d81763c3bc5ee6276dd530967eeaf21151c4a2f/pkgs/development/compilers/adoptopenjdk-bin/jdk-linux-base.nix#L92-L100
