From: "GimmeDataNow" <GimmeDataNow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: espanso-wayland: service start failure
Date: Fri, 02 Aug 2024 12:52:43 +0000
Message-ID: <249364.c2265334119@nixpkgs.nixlore.dev>
In-Reply-To: <249364@nixpkgs.nixlore.dev>
References: <249364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249364#issuecomment-2265334119
X-GitHub-Login: GimmeDataNow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you very much! It is working :).

A quick note:
If you set `programs.espanso-capdacoverride.package = pkgs.espanso-wayland` then it will error and complain about infinite recursion. I circumvented this by simply using `programs.espanso-capdacoverride.package = unstable.espanso-wayland` where `unstable = import <nixos-unstable> { config = { allowUnfree = true; nixpkgs.config.allowBroken = true; }; };`

This is probably due to an error on my part, but this resolves it regardless
