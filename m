From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] borgmatic: expose backup frequency interval
Date: Sun, 29 Jan 2023 14:10:50 +0000
Message-ID: <208841.c1407674536@nixpkgs.nixlore.dev>
In-Reply-To: <208841@nixpkgs.nixlore.dev>
References: <208841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208841#issuecomment-1407674536
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are two additional directives in the upstream timer unit that worth handling: `Persistent=true` and `RandomizedDelaySec=3h`. They are both useful for backups, persistent allows the timer to be run immediately on next boot if you happen to miss it. While random delay avoids the thundering herd effect of a whole cluster backing up at the same time, stressing the backing storage.
