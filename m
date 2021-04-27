From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protontricks: 1.4.4 -> 1.5.0
Date: Tue, 27 Apr 2021 14:07:26 +0000
Message-ID: <120612.c827635071@nixpkgs.nixlore.dev>
In-Reply-To: <120612@nixpkgs.nixlore.dev>
References: <120612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120612#issuecomment-827635071
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One thing I just wanted to mention is that with the `steam-run.patch`, the legacy runtime library paths are equivalent to the runtime paths used in the `use_bwrap` environment, so I just renamed the `use_bwrap` parameter to `proton_app_only`:
https://github.com/NixOS/nixpkgs/blob/27f60ec4b88759aa5e7524ae9a5eb26a725971ba/pkgs/tools/package-management/protontricks/steam-run.patch#L166-L181

And updated the legacy runtime code path to use `get_runtime_library_paths` with `proton_app_only=True`
https://github.com/NixOS/nixpkgs/blob/27f60ec4b88759aa5e7524ae9a5eb26a725971ba/pkgs/tools/package-management/protontricks/steam-run.patch#L245-L250
