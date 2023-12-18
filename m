From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/monado: init
Date: Mon, 18 Dec 2023 15:43:15 +0000
Message-ID: <245005.c1860852143@nixpkgs.nixlore.dev>
In-Reply-To: <245005@nixpkgs.nixlore.dev>
References: <245005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245005#issuecomment-1860852143
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It would be nice if the service would also set a symlink for `~/.config/openxr/1/active_runtime.json` from `share/openxr/1/openxr_monado.json`. Correct me if I am wrong, but I feel like the setupHook should help with this, but for some reason, if I have the monado pkg in `environment.systemPackages`, openxr_runtime_list can't find the runtime file.

The `setupHook` of `monado` does not affect packages you install using `environment.systemPackages`. But I could add an option to this module to make Monado the default runtime on the system. Note that that option might not work if for example SteamVR defines a default runtime in `~/.config/openxr`
