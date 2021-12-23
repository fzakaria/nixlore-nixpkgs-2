From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rstudio-server: Initial commit for rstudio-server and associated wrapper
Date: Thu, 23 Dec 2021 16:03:28 +0000
Message-ID: <95831.c1000396194@nixpkgs.nixlore.dev>
In-Reply-To: <95831@nixpkgs.nixlore.dev>
References: <95831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95831#issuecomment-1000396194
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The module starts up and seems to work but systemd times out and restarts it every 90s; my guess is we need to add `PIDFile = "/var/run/rstudio-server.pid";` to `serviceConfig`.

edit: this pid file isn't being created (or is very short-lived), so something else is wrong.
