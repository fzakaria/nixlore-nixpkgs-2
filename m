From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] racket: 7.9 -> 8.0
Date: Sun, 14 Feb 2021 18:06:25 +0000
Message-ID: <113128.c778815971@nixpkgs.nixlore.dev>
In-Reply-To: <113128@nixpkgs.nixlore.dev>
References: <113128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113128#issuecomment-778815971
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mzscheme tries to read some bytes from the binary in $0 which in our case does not match the real binary name. If we remove the -a then the binary name is wrong. I think this is an upstream bug which needs some patching. The file is https://github.com/racket/racket/blob/v8.0/racket/src/bc/main.c or some included file but I don't know where it tries to read it. It would be cool if we could replace the read of $0 with a better way or just hardcode the binary instead of removing the exec -a.
