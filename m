From: "greizgh" <greizgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Seahub fails to start
Date: Wed, 22 Jun 2022 16:45:50 +0000
Message-ID: <173825.c1163369401@nixpkgs.nixlore.dev>
In-Reply-To: <173825@nixpkgs.nixlore.dev>
References: <173825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/173825#issuecomment-1163369401
X-GitHub-Login: greizgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue is because default Django version on 22.05 is now 3.2.13 where seahub 8.0.8 expects Django 2 (EOL).

Ideally, we should update to latest seahub. But then this pulls the full seafile-server dependency as well.
Since seafile-server was rewritten from C to Go between 8.x and 9.x, this is a non trivial effort, any help is welcome.
