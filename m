From: "WhyNotHugo" <WhyNotHugo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Installing vim plugins results in vim not reading the default configuration file
Date: Sun, 12 Jun 2022 19:09:17 +0000
Message-ID: <177375.c1153264831@nixpkgs.nixlore.dev>
In-Reply-To: <177375@nixpkgs.nixlore.dev>
References: <177375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177375#issuecomment-1153264831
X-GitHub-Login: WhyNotHugo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to happen here: https://github.com/NixOS/nixpkgs/blob/634141959076a8ab69ca2cca0f266852256d79ee/pkgs/applications/editors/neovim/utils.nix#L181

Apparently, the configuration file will be wrapped if `configure` is not empty. This kinda makes sense, since `configure` can contain configuration overrides.

However, installing plugins also triggers this, but installing plugins is more of a "hey, put this in `runtimepath`". It doesn't _need_ to override the config.
