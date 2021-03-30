From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitlab: Always restart gitlab.service
Date: Tue, 30 Mar 2021 15:42:20 +0000
Message-ID: <117261.c810369711@nixpkgs.nixlore.dev>
In-Reply-To: <117261@nixpkgs.nixlore.dev>
References: <117261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117261#issuecomment-810369711
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bgamari Could you try disabling the puma worker killer by setting `systemd.services.gitlab.environment.DISABLE_PUMA_WORKER_KILLER = "1"`? That should at least tell us if this is caused by the worker killer. The worker killer shouldn't kill the master process, though, so if this solves your issue, that's pretty strange.
