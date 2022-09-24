From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] akkoma: init at 3.5.0
Date: Sat, 24 Sep 2022 14:11:38 +0000
Message-ID: <192285.c1256977864@nixpkgs.nixlore.dev>
In-Reply-To: <192285@nixpkgs.nixlore.dev>
References: <192285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192285#issuecomment-1256977864
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Instead of relying on the pleroma module, this PR now introduces a dedicated akkoma module that uses `elixirConf` to generate the configuration file from an attribute set, supporting secrets through `replace-secret`. I copy‐edited the pleroma test to make use of it.

Since Akkoma does not bundle a frontend, the module takes care of that and includes a few options to override its default settings, styles and themes.

I wasn’t sure about the proper way to integrate the (primary) frontend with the rest of nixpkgs. It is currently available at `akkoma-frontends.pleroma-fe`.
