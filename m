From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam crashes amdgpu with mesa 20.0.8
Date: Sun, 26 Jul 2020 19:20:44 +0000
Message-ID: <92807.c664029390@nixpkgs.nixlore.dev>
In-Reply-To: <92807@nixpkgs.nixlore.dev>
References: <92807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/92807#issuecomment-664029390
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upgrading to 20.1.3/4 didn't fix this for me.  I had to remove `~/.cache/radv_builtin_shaders*`.  Satisfactory was crashing 100% with `ac_rtld error: !part->elf`, and now it works...

I have a feeling caching is broken across the board in mesa right now due to `disk_cache_get_function_identifier` falling back to timestamps, which are 0 in the nix store.
