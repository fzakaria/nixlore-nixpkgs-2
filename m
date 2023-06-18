From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] isync: Disable the XOAUTH2 support by default as it caused regressions
Date: Sun, 18 Jun 2023 16:42:57 +0000
Message-ID: <235959.c1596204105@nixpkgs.nixlore.dev>
In-Reply-To: <235959@nixpkgs.nixlore.dev>
References: <235959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235959#issuecomment-1596204105
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think the issue you mention is caused by XOAUTH2-related changes. After this PR, `mbsync` works exactly as it worked before #235148. *Connection reset by peer* means that the server decided to close the connection. Either because it crashed or because it just closed the socket. In the latter case, you might find the reason in server's log (if you have access to it).
