From: "kashw2" <kashw2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_toolbox_0.0.99.3_=E2=86=92_0.0.99.4?=
Date: Thu, 03 Aug 2023 07:36:40 +0000
Message-ID: <243113.c1663445420@nixpkgs.nixlore.dev>
In-Reply-To: <243113@nixpkgs.nixlore.dev>
References: <243113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243113#issuecomment-1663445420
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've had a crack at this and it seems like there are a few issues that I've encountered:
- https://github.com/containers/toolbox/pull/1216 changed how completions are made available and required running a meson build that runs a python file. After attempting to run the meson.build file I was left with an issue where it would require systemd to complete which I wasn't able to get past. This in itself could be overcome if we just skipped adding completion for this version however I'm not sure how well it'd go over with maintainers removing it and not working a fix.
- Tests at least when I was working on this had to be disabled via `doCheck = false` because of an error that would occur during them related to cgroups and `/proc/filesystems`.
- When built without completions and with `doCheck = false`. The binary required sudo or would return an issue with podman. This doesn't seem to be present with `0.0.99.3`.

I'll continue working towards this and see if i can get anywhere.
