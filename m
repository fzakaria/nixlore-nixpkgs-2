From: "svanderburg" <svanderburg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] systemd: stop reading from /etc/systemd-mutable
Date: Sun, 14 Mar 2021 20:31:10 +0000
Message-ID: <112891.c798974479@nixpkgs.nixlore.dev>
In-Reply-To: <112891@nixpkgs.nixlore.dev>
References: <112891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112891#issuecomment-798974479
X-GitHub-Login: svanderburg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse There is one caveat -- I can indeed not load anything if the directory in the `SYSTEMD_UNIT_PATH` does not exist yet. So after creating the directory, I had to reboot to make it work. But after the reboot, I could add and remove things, do a `daemon-reload` and then `start` or `stop` the stuff I want.

So we must probably make sure that if other paths have been configured, the directories already exist before starting systemd.

Have you already started working on a pull request? If not, I was actually planning to pick this up myself soon.
