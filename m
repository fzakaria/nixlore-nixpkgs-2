From: "seqizz" <seqizz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 23.05: gitea sets `custom/conf/app.ini` as read-only and fails startup
Date: Mon, 31 Jul 2023 20:18:04 +0000
Message-ID: <235442.c1659070745@nixpkgs.nixlore.dev>
In-Reply-To: <235442@nixpkgs.nixlore.dev>
References: <235442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/235442#issuecomment-1659070745
X-GitHub-Login: seqizz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another semi-related note:

```
gitea[9831]: 2023/07/31 22:03:13 cmd/web.go:170:serveInstalled() [E] Unable to update WORK_PATH=/var/lib/gitea to config "/var/lib/gitea/custom/conf/app.ini": failed to save "/var/lib/gitea/custom/conf/app.ini": open /var/lib/gitea/custom/conf/app.ini: permission denied
gitea[9831]: You must set it manually, otherwise there might be bugs when accessing the git repositories.
```

I couldn't find a similar one on issue list (in this case gitea starts OK but doesn't allow repository pull/push), probably because I am using unstable.gitea package (v1.20.1) on 23.05.

As a nasty workaround, I had to add following to the config:

```
services.gitea.extraConfig = ''
  [DEFAULT]
  WORK_PATH=/var/lib/gitea
'';
```
