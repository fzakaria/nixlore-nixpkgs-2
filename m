From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dendrite: rename http(s)Port to http(s)Address
Date: Mon, 14 Mar 2022 11:05:03 +0000
Message-ID: <163772.c1066649025@nixpkgs.nixlore.dev>
In-Reply-To: <163772@nixpkgs.nixlore.dev>
References: <163772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163772#issuecomment-1066649025
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your work.

The change from port to address enables dendrite listen on some specified address like localhost instead of all addresses, which is good when using a reverse proxy.
Also, it is consistent with upstream.

However, IMHO, it has some disadvantages:
1. backward incompatibility
2. nixos user needs to find the format of the new option `http(s)Address`

What about adding a new option like `ip` defaulting to "" (empty string) instead of changing the option `http(s)Port` to `http(s)Address` or at least adding an example for `http(s)Address`?
