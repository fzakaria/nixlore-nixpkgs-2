From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rustc broken on musl
Date: Mon, 27 Jun 2022 07:51:38 +0000
Message-ID: <179242.c1167007343@nixpkgs.nixlore.dev>
In-Reply-To: <179242@nixpkgs.nixlore.dev>
References: <179242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179242#issuecomment-1167007343
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From what I remember about this issue, rust considers musl == static, putting their own libc build into the binary, in their upstream targets. pkgsStatic.rustc works, and also uses musl.
The problems start with musl + dynamic linking, because that's not really a target supported by upstream rust. Alpine and Void have their patches to support it.
