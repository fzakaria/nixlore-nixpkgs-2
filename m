From: "bgamari" <bgamari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab: 13.8.5 -> 13.9.4
Date: Mon, 22 Mar 2021 18:25:03 +0000
Message-ID: <116798.c804291811@nixpkgs.nixlore.dev>
In-Reply-To: <116798@nixpkgs.nixlore.dev>
References: <116798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116798#issuecomment-804291811
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> By default, the Puma Worker Killer will restart a worker if it exceeds a memory limit. Additionally, rolling restarts of Puma workers are performed every 12 hours.

Quite right. However, in this case the `gitlab` NixOS module is incorrect, since it specifies `restart=on-failure` for the `gitlab.service` unit. This should be `restart=always` since otherwise the service will not restart after puma worker killer kicks in.

I have opened https://github.com/NixOS/nixpkgs/pull/117261 to fix this.
