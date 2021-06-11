From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ExecStartPre can only be overridden, not modified
Date: Fri, 11 Jun 2021 06:57:27 +0000
Message-ID: <106307.c859329659@nixpkgs.nixlore.dev>
In-Reply-To: <106307@nixpkgs.nixlore.dev>
References: <106307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106307#issuecomment-859329659
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That is correct. Nowadays, `preStart` sets `serviceConfig.ExecStartPre` to a list value, which is merged according to the usual rules (`lib.mkBefore`, etc). If you need to replace all `ExecStartPre`s you can use `lib.mkForce`.
If you use a string instead of a list of strings, I believe merging may error out.
