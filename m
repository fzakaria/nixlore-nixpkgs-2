From: "rhoriguchi" <rhoriguchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/prowlarr: Add dataDir config option
Date: Thu, 20 Oct 2022 20:28:13 +0000
Message-ID: <195273.c1286105660@nixpkgs.nixlore.dev>
In-Reply-To: <195273@nixpkgs.nixlore.dev>
References: <195273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195273#issuecomment-1286105660
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please use a bind mount instead, as a separate `dataDir` will not work well with `DynamicUser`´and I'm not in favor of allocating a static uid/gid for sonarr.
> 
> Read up on the discussion in the PR where this module was created: [#136039 (comment)](https://github.com/NixOS/nixpkgs/pull/136039#discussion_r722317458)

So the reason for me wanting a `dataDir` option is so that I can back up the stateful files with no issues. This application sadly has some database with all the settings so it's extremely hard to configure it with nix and I don't feel like setting it up again if I reset my server. So here is my specific use case, I just want to be sure the `dataDir` is where I expect it. 

https://github.com/rhoriguchi/nixos-setup/blob/5e281ed38a4921295a5c354d915f3c29ea7ce328/configuration/devices/headless/server/rsnapshot.nix#L47

**cc** @jdreaver
