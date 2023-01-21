From: "jmcdo29" <jmcdo29@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: System-wide GStreamer installation lacks access to basic plugins
Date: Sat, 21 Jan 2023 23:30:03 +0000
Message-ID: <187765.c1399353432@nixpkgs.nixlore.dev>
In-Reply-To: <187765@nixpkgs.nixlore.dev>
References: <187765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/187765#issuecomment-1399353432
X-GitHub-Login: jmcdo29
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For now, as a temporary fix, I've added a location of `libgstcoreelemets.so` and `libgstcoretracers.so` found via `fd libgstcoreelements.st /nix/store | grep gstreamer-1.20.3` to the `GST_PLUGIN_SYSTEM_PATH_1_0` env variable in my shell configuration (`.zshrc` in my case) and it's now working as expected. Feels very hacky, but it's doing the trick for anyone else who comes across this.
