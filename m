From: "cschierig" <cschierig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] buildFHSEnv: use bubblewrap by default
Date: Thu, 27 Apr 2023 19:39:11 +0000
Message-ID: <225748.c1526270540@nixpkgs.nixlore.dev>
In-Reply-To: <225748@nixpkgs.nixlore.dev>
References: <225748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225748#issuecomment-1526270540
X-GitHub-Login: cschierig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I use `buildFHSUserEnv` to run neovim with my lua config as many of the language servers expect certain executables in certain places. bubblewrap doesnt't seem to be able to access files and directories owned by root. I discovered this when trying to `sudoedit` my nixos config.

 While the fix for now was to just switch to `buildFHSEnvChroot`,in the long term there probably needs to be a way for software which only works in an fhs environment to access files and directories owned by root.
