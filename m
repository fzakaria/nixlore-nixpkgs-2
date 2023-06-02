From: "DeeUnderscore" <DeeUnderscore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 23.05: gitea sets `custom/conf/app.ini` as read-only and fails startup
Date: Fri, 02 Jun 2023 21:21:33 +0000
Message-ID: <235442.c1574329453@nixpkgs.nixlore.dev>
In-Reply-To: <235442@nixpkgs.nixlore.dev>
References: <235442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/235442#issuecomment-1574329453
X-GitHub-Login: DeeUnderscore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had the same error message that came up during  `gitea-pre-start` (so the `ExecStartPre` script that the NixOS module uses, not Gitea server proper).

This was because I had LFS enabled by setting `services.gitea.settings.server.LFS_START_SERVER = "true"`, rather than `services.gitea.lfs.enable = true`.

Prior to 23.05, the NixOS module unconditionally provisioned the LFS token in `app.ini` during `ExecStartPre`, while now it only does that if `services.gitea.lfs.enable` is true. If LFS is enabled and the startup script does not provision the token, Gitea takes it upon itself to provision the token, and fails to write it to `app.ini`.

Of course, there are other issues that could produce the same error.
