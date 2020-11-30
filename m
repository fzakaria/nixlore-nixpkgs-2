From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kresd service: switch .listenDoH to new implementation
Date: Mon, 30 Nov 2020 13:07:23 +0000
Message-ID: <103633.c735774631@nixpkgs.nixlore.dev>
In-Reply-To: <103633@nixpkgs.nixlore.dev>
References: <103633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103633#issuecomment-735774631
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For reference, my reading is that the HTTP challenge only uses port 80:

> This request MUST be sent to TCP port 80 on the HTTP server.

https://tools.ietf.org/id/draft-ietf-acme-acme-18.html#rfc.section.8.3

In particular, "doh2" in kresd does not even implement insecure http, so it can't be used to affect this ACME challenge.  (The answer over port 80 may be a redirect to https, but in that case you can surely redirect to a better place instead.)
