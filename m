From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] win-pvdrivers: unstable-2015-07-01 -> unstable-2023-08-17, win-signed-gplpv-drivers: remove
Date: Thu, 17 Aug 2023 12:53:59 +0000
Message-ID: <249701.c1682235666@nixpkgs.nixlore.dev>
In-Reply-To: <249701@nixpkgs.nixlore.dev>
References: <249701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249701#issuecomment-1682235666
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Huh, what is ofborg up to? "Connection reset by peer"? Why would _that_ happen.

Looks like [web.archive.org throttles the HTTP calls and may arbitrary closes the connection](https://github.com/brave/brave-browser/issues/3437#issuecomment-584234756) when an HTTP client makes too many requests to the web.archive.org server.

EDIT: Added curlOpts option to fetchUrl to add retry and backoff delay.
