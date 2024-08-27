From: "garret" <garret@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Borg Backup does not auto-compact prunes anymore.
Date: Tue, 27 Aug 2024 14:37:46 +0000
Message-ID: <195679.c2312753409@nixpkgs.nixlore.dev>
In-Reply-To: <195679@nixpkgs.nixlore.dev>
References: <195679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/195679#issuecomment-2312753409
X-GitHub-Login: garret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, just to be sure, how do you make sure that a `borg compact` is run after `borg prune` when a borgbackup job is setup in the `configuration.nix`? I have already configured the `services.borgbackup.jobs.<name>.prune.keep` option but not any `postPrune` or `extraPruneArgs`.

I cannot see a "`services.borgbackup.jobs.<name>.compact`" option but only a `services.borgbackup.jobs.<name>.extraCompactArgs` option. Should I just include this last option like below and it should be ok?
```
    services.borgbackup.jobs.mybackupjob.extraCompactArgs = [];
```
