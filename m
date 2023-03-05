From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: first-class PROXY protocol support
Date: Sun, 05 Mar 2023 17:30:28 +0000
Message-ID: <213510.c1455152972@nixpkgs.nixlore.dev>
In-Reply-To: <213510@nixpkgs.nixlore.dev>
References: <213510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213510#issuecomment-1455152972
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Don't we need some assertions around proxyProtocol? I vaguely remember that it disabled other protocols.

PROXY protocol disable normal HTTP requests, the only broken scenario I see is ACME retrieval of certificates.

If you have only PROXY listeners and you ask for a ACME certificate, it will fail.
Therefore, we should have an assert error for this kind of stuff and I think that's pretty much it?
