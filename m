From: "JOOpdenhoevel" <JOOpdenhoevel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/home-assistant: change systemd network target
Date: Sat, 24 Apr 2021 10:49:35 +0000
Message-ID: <120309.c826073902@nixpkgs.nixlore.dev>
In-Reply-To: <120309@nixpkgs.nixlore.dev>
References: <120309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120309#issuecomment-826073902
X-GitHub-Login: JOOpdenhoevel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One integration that had some problems is [met.no](https://www.home-assistant.io/integrations/met/). If it can't fetch the weather data at startup, there are some error messages saying that the configuration is incorrect and no weather data is available for a couple of minutes. This might lead to some problems if automation is depending on the weather, and I think met.no is even part of the default configuration of Home Assistant. This is certainly not a special case.

However, I've also figured that there might be a scenario where one doesn't want their Home Assistant server to have any connection to any network whatsoever. In this case, starting Home Assistant after `network-online.target` would probably mean that Home Assistant won't start at all.

Adding the target manually is an option and also what I'm doing right now, but it is rather hacky to NixOS standards; Newcomers will probably miss this. So, may I suggest adding an option to wait for `network-online` instead of `network`?
