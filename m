From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitea: needs gnupg in its path to sign commits
Date: Sun, 27 Nov 2022 14:53:06 +0000
Message-ID: <203183.rc1032945122@nixpkgs.nixlore.dev>
In-Reply-To: <203183.rc1032894310@nixpkgs.nixlore.dev>
References: <203183@nixpkgs.nixlore.dev> <203183.rc1032894310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203183#discussion_r1032945122
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitea.nix b/nixos/modules/services/misc/gitea.nix
> @@ -483,7 +483,7 @@ in
>        description = "gitea";
>        after = [ "network.target" ] ++ lib.optional usePostgresql "postgresql.service" ++ lib.optional useMysql "mysql.service";
>        wantedBy = [ "multi-user.target" ];
> -      path = [ gitea pkgs.git ];
> +      path = with pkgs; [ gitea git gnupg ];

Just this:
```
gitea[582840]:         fatal: failed to write commit object
gitea[582840]:         error: gpg failed to sign the data
gitea[582840]:         Error: exit status 128 - error: gpg died of signal 31
gitea[582840]: 2022/11/27 15:40:01 ...s/repository/init.go:347:initRepoCommit() [E] Failed to commit: [commit --author=...
systemd-coredump[589449]: [🡕] Process 589447 (gpg) of user 997 dumped core.
```
I'll try making sure the agent is available for the `gitea` user.
