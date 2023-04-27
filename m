From: "LuisChDev" <LuisChDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] buildFHSEnv: use bubblewrap by default
Date: Thu, 27 Apr 2023 23:51:03 +0000
Message-ID: <225748.c1526785258@nixpkgs.nixlore.dev>
In-Reply-To: <225748@nixpkgs.nixlore.dev>
References: <225748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225748#issuecomment-1526785258
X-GitHub-Login: LuisChDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, I second @cschierig here, I was going to ask if there were any plans to allow overriding the read-only mounts (there are no ways of doing so, I believe). Even if you override them by issuing a `--dev-mount` in `extraBwrapArgs`, there is the issue of ownership of the files. The NordVPN CLI client I'm packaging requires an FHS environment (unfree, hardcoded paths) and needs to modify `resolv.conf`. Hopefully we find a solution soon.
