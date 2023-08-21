From: "jys1670" <jys1670@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: genymotion failed to start
Date: Mon, 21 Aug 2023 09:54:20 +0000
Message-ID: <226867.c1686016412@nixpkgs.nixlore.dev>
In-Reply-To: <226867@nixpkgs.nixlore.dev>
References: <226867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226867#issuecomment-1686016412
X-GitHub-Login: jys1670
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still relevant. Genymotion tries to load some Qt plugins from nixpkgs and fails for whatever reason.
I was able to workaround it by doing `unset QT_PLUGIN_PATH`.
`nix-shell --pure -p genymotion` used to work before too but is failing now (and it's unclear why, since its effects are similar to `unset QT_PLUGIN_PATH`, I guess genymotion still picks something from env vars besides plugins)
