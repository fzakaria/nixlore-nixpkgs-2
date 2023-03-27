From: "ravenjoad" <ravenjoad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] octave: 7.3.0 -> 8.1.0
Date: Mon, 27 Mar 2023 18:30:52 +0000
Message-ID: <223237.c1485665040@nixpkgs.nixlore.dev>
In-Reply-To: <223237@nixpkgs.nixlore.dev>
References: <223237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223237#issuecomment-1485665040
X-GitHub-Login: ravenjoad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am investigating why the packages did start to fail. From Octave's release notes (https://octave.org/NEWS-8.html): 

> Octave’s libraries are now built using symbol visibility by default. That means that fewer symbols are exported from these libraries. Configure with `--disable-lib-visibility-flags` to export all symbols (as in previous versions).

From first glances, it seems like they are because the `verror` macro had some changes made to it.
