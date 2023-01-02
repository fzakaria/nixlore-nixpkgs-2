From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] paperless-ngx: fix build
Date: Mon, 02 Jan 2023 11:28:16 +0000
Message-ID: <208723.c1368865067@nixpkgs.nixlore.dev>
In-Reply-To: <208723@nixpkgs.nixlore.dev>
References: <208723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208723#issuecomment-1368865067
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@erikarvstedt I fixed it in this PR, as paperless-ngx fails without the first fix, anyway. 

The nixOS test timeout was due to a race condition in the startup of the celery worker. The celery scheduler first runs the migration scripts (in `preStart`) and isn't available to the worker yet. The worker fails and after reaching the restart Limit of 5, it will not be restarted. This causes the documents to not be consumed and the curl call to timeout.

The fix was rather easy then. I added a line with `after` in the systemd module which fixes the race condition.
