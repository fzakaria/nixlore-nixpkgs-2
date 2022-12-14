From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/github-runner: add workDir option
Date: Wed, 14 Dec 2022 20:51:38 +0000
Message-ID: <205526.c1352156858@nixpkgs.nixlore.dev>
In-Reply-To: <205526@nixpkgs.nixlore.dev>
References: <205526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205526#issuecomment-1352156858
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This part I did not do, I am a little foggy on the intent here. What start/stop script should this be part of?

The intent is to keep the current semantics of `RuntimeDirectory=`: systemd makes sure that the service always starts with a clean runtime directory (see _systemd.exec(5)_). I think it's a good idea to remove artifacts from a previous service run.
