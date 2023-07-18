From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox module: unable to pass third-party native messaging hosts
Date: Tue, 18 Jul 2023 08:51:30 +0000
Message-ID: <227303.c1639806670@nixpkgs.nixlore.dev>
In-Reply-To: <227303@nixpkgs.nixlore.dev>
References: <227303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/227303#issuecomment-1639806670
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I digged into this again recently - it seems there's some weird interaction between `nixos/modules/programs/firefox.nix` calling `cfg.package.override` with some `extraNativeMessagingHosts`, and setting `nixpkgs.config.firefox`, while `pkgs/applications/networking/browsers/firefox/wrapper.nix` *also* reading from `nixpkgs.config.firefox` to decide what to add to there.

I decided to remove the web-eid option from nixpkgs.config.firefox, to prevent that conflict from happening: https://github.com/NixOS/nixpkgs/pull/244137
