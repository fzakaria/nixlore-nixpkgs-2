From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `services.phpfpm` creates a master process for every pool
Date: Fri, 01 Jul 2022 17:46:43 +0000
Message-ID: <111570.c1172578421@nixpkgs.nixlore.dev>
In-Reply-To: <111570@nixpkgs.nixlore.dev>
References: <111570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111570#issuecomment-1172578421
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not opposed to the idea of running a master per-pool but the current config structure is messed up a bit in this case because the global options are global in the config, but not global in behaviour. So if you set `process.max` it won't actually limit the processes overall. Or if you want to set `emergency_restart_threshold` for one pool you can't do this.

Maybe it would make more sense to update `services.phpfpm.settings` to be the "default global settings" and add a `services.phpfpm.pools.<name>.globalSettings` so that 1. It is clear that the global settings apply to each pool individually and 2. If we are going to run multiple masters we can actually benefit from it.

Other items I would like to see:

1. Consider running as a non-privledged user since we are only going to have one pool and so one `user` setting anyways.
2. Consider renaming `services.phpfpm.settings` → `services.phpfpm.defaultGlobalSettings` and `services.phpfpm.pools.<name>.settings` → `services.phpfpm.pools.<name>.poolSettings`.
