From: "seppeljordan" <seppeljordan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.black: Move optional deps to passthru
Date: Fri, 23 Sep 2022 00:32:50 +0000
Message-ID: <192462.c1255685786@nixpkgs.nixlore.dev>
In-Reply-To: <192462@nixpkgs.nixlore.dev>
References: <192462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192462#issuecomment-1255685786
X-GitHub-Login: seppeljordan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My testing suggests that the `blackd` command will still be available even when the `aiohttp` dependency is not available at build time. Should the user try to execute `blackd` while `aiohttp` is not available at runtime they will experience an exception and `blackd` will fail.

EDIT: In this change I made `aiohttp` available at buildtime anyway since it is needed for some of the tests.
