From: "bgamari" <bgamari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitlab: Always restart gitlab.service
Date: Mon, 22 Mar 2021 18:42:14 +0000
Message-ID: <117261.c804303916@nixpkgs.nixlore.dev>
In-Reply-To: <117261@nixpkgs.nixlore.dev>
References: <117261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117261#issuecomment-804303916
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@petabyteboy I am fairly confident in my diagnosis of the issue. Every 12 hours I see something like:
```
Mar 22 13:05:13 gitlab puma[9879]: {"timestamp":"2021-03-22T17:05:13.856Z","pid":9879,"message":"- Gracefully shutting down workers..."}
Mar 22 13:05:14 gitlab puma[9879]: {"timestamp":"2021-03-22T17:05:14.056Z","pid":9879,"message":"=== puma shutdown: 2021-03-22 13:05:14 -0400 ==="}
Mar 22 13:05:14 gitlab puma[9879]: {"timestamp":"2021-03-22T17:05:14.056Z","pid":9879,"message":"- Goodbye!"}
Mar 22 13:05:14 gitlab systemd[1]: gitlab.service: Succeeded.
```
`systemd` makes no further attempt to restart the service.

I am trying this patch in production. We'll see whether the service dies again tonight.
