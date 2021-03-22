From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitlab: Always restart gitlab.service
Date: Mon, 22 Mar 2021 18:30:44 +0000
Message-ID: <117261.c804295812@nixpkgs.nixlore.dev>
In-Reply-To: <117261@nixpkgs.nixlore.dev>
References: <117261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117261#issuecomment-804295812
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm I'm not sure about this. I have an instance running for >24h with puma and the service is still (or rather again) running. I would assume the worker processes are restarted by the main process when they are killed and systemd isn't involved in this, since the killed worker processes are not at the top of the process hierarchy of the service.
