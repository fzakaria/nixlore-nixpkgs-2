From: "permahorse" <permahorse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] buildFHSEnv: use bubblewrap by default
Date: Thu, 11 May 2023 10:29:11 +0000
Message-ID: <225748.c1543742835@nixpkgs.nixlore.dev>
In-Reply-To: <225748@nixpkgs.nixlore.dev>
References: <225748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225748#issuecomment-1543742835
X-GitHub-Login: permahorse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update: houdini package now works fine with new `buildFHSEnv`.

cause for errors were new default flags to bwrap in buildFHSEnv: `--die-with-parent` and `--unshare-pid` that were both interfering with the way houdini wants to work (in short: it spawns some licensing-related processes and expects at least one of them to live after main process exit, and allow multiple program instances to check existence of that process)
