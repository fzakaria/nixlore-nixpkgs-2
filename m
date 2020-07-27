From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] transmission: apply RFC0042 and harden the service
Date: Mon, 27 Jul 2020 08:43:38 +0000
Message-ID: <92106.c664206864@nixpkgs.nixlore.dev>
In-Reply-To: <92106@nixpkgs.nixlore.dev>
References: <92106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92106#issuecomment-664206864
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for the report! Only `stateDir` is normal because of `BindPaths=`. But I fear that torrents loaded before the change of this PR keep their paths to the previously configured `download-dir`. Indeed with this current PR `transmission-daemon` is always configured to download in `/var/lib/transmission/Downloads`, but maybe this applies only to new torrents, I'll have to test. In such case it would indeed be better to add those paths to `ReadWritePaths=` and the AppArmor profile for backward-compatibility.

I have my `download-dir` configured to be outside my `state-dir` since it shares files with other services. The error happened with a freshly downloaded torrent which was added after this PR was applied.
