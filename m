From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl: 8.0.1 -> 8.1.1
Date: Sun, 28 May 2023 16:15:28 +0000
Message-ID: <232531.c1566187726@nixpkgs.nixlore.dev>
In-Reply-To: <232531@nixpkgs.nixlore.dev>
References: <232531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232531#issuecomment-1566187726
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`curlFull` apparently does not enable HTTP/3

@Izorkin: I thought you referred to nixpkgs master, not curl master.  I see them writing that nghttp2 1.52 is bad for curl, but we don't use that (yet).  I don't see hint that our current version is bad.  (update to 1.53 could be done, but it's a huge rebuild)

EDIT: `curl*.tests.nginx-http3` seems to (always) depend on `curlHTTP3`, but I image any nixos test will be very expensive in case you rebuild curl...
