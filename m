From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: evolution-ews: Adding accounts doesn't work
Date: Sat, 17 Sep 2022 13:43:11 +0000
Message-ID: <190887.c1250074284@nixpkgs.nixlore.dev>
In-Reply-To: <190887@nixpkgs.nixlore.dev>
References: <190887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/190887#issuecomment-1250074284
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What DE do you use ? Can you look at logs in journalctl --user ?

Can you try enabling programs.dconf.enable ? Can you check that you have a keyring defined in seahorse ?

Can you double check that you don't have evolution installed twice (with a second copy in environment.systemPackages, in nix-env -q or in home-manager) ?

An old bug which is supposed to be fixed upstream causes webkit to display blank pages, and OAuth does rely on webkit to log you in, so can you try setting this option:
`environment.variables.WEBKIT_DISABLE_COMPOSITING_MODE = "1";`
