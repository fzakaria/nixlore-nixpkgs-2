From: "ankhers" <ankhers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] CockroachDB: 20.1.8 -> {20.2.18, 21.1.13, 21.2.4}
Date: Thu, 13 Jan 2022 14:33:13 +0000
Message-ID: <152626.c1012191352@nixpkgs.nixlore.dev>
In-Reply-To: <152626@nixpkgs.nixlore.dev>
References: <152626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152626#issuecomment-1012191352
X-GitHub-Login: ankhers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you tell nixos to start the cockroach service with one of these versions of the cockroachdb package, you will get an error because we are calling start WITHOUT `--join` when we do not specify other nodes and it complains that `--join` is mandatory when calling the `start` function. But passing `--join "127.0.01"` seemed to have been good enough to get it started. I will edit the service as well to fix this issue.
