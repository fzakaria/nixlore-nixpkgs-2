From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.sanic: unbreak on Darwin
Date: Mon, 20 Feb 2023 13:23:52 +0000
Message-ID: <217311.c1437021487@nixpkgs.nixlore.dev>
In-Reply-To: <217311@nixpkgs.nixlore.dev>
References: <217311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217311#issuecomment-1437021487
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You probably want

```patch
-, doCheck ? true
+, doCheck ? !stdenv.isDarwin
```
