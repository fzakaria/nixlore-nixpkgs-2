From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitea: add WORK_PATH to config, fix 1.20
Date: Sun, 23 Jul 2023 09:26:26 +0000
Message-ID: <241497.c1646791825@nixpkgs.nixlore.dev>
In-Reply-To: <241497@nixpkgs.nixlore.dev>
References: <241497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241497#issuecomment-1646791825
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, Im using just gitea and the issue i have is gitea wanting to set the missing WORK_PATH variable in its config, but failing because its read-only and aborting immediately. 
```
Jul 23 10:56:50 patchouli gitea[1129269]: 2023/07/23 10:56:46 cmd/web.go:170:serveInstalled() [E] Unable to update WORK_PATH=/var/lib/gitea to config "/var/lib/gitea/custom/conf/app.ini": failed to save "/var/lib/gitea/custom/conf/app.ini": open /var/lib/gitea/custom/conf/app.ini: permission denied
Jul 23 10:56:50 patchouli gitea[1129269]: You must set it manually, otherwise there might be bugs when accessing the git repositories.
```
Which is also why im so confused this got closed in favour of #244843 because I dont see said fix there or a mention in the upstream changelog that the behaviour changed, i dont think the service type has anything to do with what this PR originally fixed?

EDIT: as i was removing a deprecated entry from gitea.settings it still gives me that error but now stays active (so more of a warning i suppose) so im guessing this didnt cause the crash but using a deprecated setting (`[indexer].UPDATE_BUFFER_LEN`) did? Works for me i suppose
