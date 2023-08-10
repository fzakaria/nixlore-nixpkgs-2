From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/starship: Allow using presets
Date: Thu, 10 Aug 2023 00:34:19 +0000
Message-ID: <210745.c1672362401@nixpkgs.nixlore.dev>
In-Reply-To: <210745@nixpkgs.nixlore.dev>
References: <210745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210745#issuecomment-1672362401
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did something similar in my local config, I have a simple shell script that just dumps all the presets into local TOML files, and then I have a module that declares all the presets as options, and for any enabled prefix it loads the TOML file and maps `mkDefault` onto every value (with `lib.mapAttrsRecursive`). With this approach I just have to occasionally run the update script, and then add a new preset name to the presets list if any new TOML files show up.

The approach in this PR has the downside of only allowing one preset at a time. Meanwhile in my local config I enable both `nerd-font-symbols` and `bracketed-segments`.
