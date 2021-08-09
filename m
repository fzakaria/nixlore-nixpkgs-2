From: "NomisIV" <NomisIV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Neovim missing libstdc++.so.6
Date: Mon, 09 Aug 2021 12:16:19 +0000
Message-ID: <130152.c895174620@nixpkgs.nixlore.dev>
In-Reply-To: <130152@nixpkgs.nixlore.dev>
References: <130152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130152#issuecomment-895174620
X-GitHub-Login: NomisIV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have found a horrible workaround for this:

`LD_LIBRARY_PATH=$(ls -d /nix/store/*gcc-10.3.0-lib)/lib nvim`

It works because it adds the libstdc++.so.6 library to the LD_LIBRARY_PATH, which is recognized by treesitter.
