From: "izik1" <izik1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] freshrss: init at 1.18.1, tests and module
Date: Mon, 11 Oct 2021 08:50:00 +0000
Message-ID: <133035.c939821454@nixpkgs.nixlore.dev>
In-Reply-To: <133035@nixpkgs.nixlore.dev>
References: <133035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133035#issuecomment-939821454
X-GitHub-Login: izik1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

notes from trying to run a version of this locally:
- `data/do-install.txt` doesn't seem to exist in the source package
- permissions aren't sufficient enough for the data dir (needs to be writable by freshrss)
- missing `opml.default.xml` (required for setting a password in the manual setup)
- missing configuration for the service user (name, group)
- attempting to run `systemctl start freshrss-config.service` will cause errors due to permissions
general polish things that probably aren't strictly required:
- no way of configuring the state dir
- some other things that slip my mind
The permissions problems could probably be solved by implementing some variation of https://github.com/NixOS/nixpkgs/pull/133035#discussion_r685967900
