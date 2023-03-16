From: "bergkvist" <bergkvist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildGoModule doesn't correctly parse CFLAGS from dependencies
Date: Thu, 16 Mar 2023 02:13:03 +0000
Message-ID: <221375.c1471175441@nixpkgs.nixlore.dev>
In-Reply-To: <221375@nixpkgs.nixlore.dev>
References: <221375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/221375#issuecomment-1471175441
X-GitHub-Login: bergkvist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @qbit! This did indeed work!

In case someone else stumbles upon this: Last time I tested out `proxyVendor = true;`, I had also set the `GOPRIVATE` environment variable, which caused `GONOPROXY` to be set to the same value - which again caused the private/cached repos to be ignored by the `file://`-proxy and not be found. Removing the `GOPRIVATE` environment variable allowed me to successfully build.
