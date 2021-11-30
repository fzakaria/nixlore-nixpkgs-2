From: "pmeiyu" <pmeiyu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add webdav-server-rs
Date: Tue, 30 Nov 2021 01:07:09 +0000
Message-ID: <146965.c982184636@nixpkgs.nixlore.dev>
In-Reply-To: <146965@nixpkgs.nixlore.dev>
References: <146965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146965#issuecomment-982184636
X-GitHub-Login: pmeiyu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why are we no longer using dynamic users?

1. Because this program actively detects if it is running in root account when it starts and uses that privilege to switch to respective unix user when a user logs in.
Even if it's granted the CAP_SETUID and CAP_SETGID capability, its self detection still fails on start.  This should be fixed by upstream developer. 

2. WebDAV files should be easily accessible by system user. It's easier to grant read/write permissions to system users if we use a special webdav user rather than dynamic user.
