From: "sir4ur0n" <sir4ur0n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nixosTest`: How to get `stdout`/`stderr` as they come during a `execute` or `succeed`?
Date: Mon, 06 Mar 2023 08:53:40 +0000
Message-ID: <219352.c1455726151@nixpkgs.nixlore.dev>
In-Reply-To: <219352@nixpkgs.nixlore.dev>
References: <219352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/219352#issuecomment-1455726151
X-GitHub-Login: sir4ur0n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you @AleXoundOS that does the trick indeed! :heart: 

It might be worth adding to the documentation, what do you all think? The only occurrence of `>&2` is in:
> If the command detaches, it must close stdout, as execute will wait for this to consume all output reliably. This can be achieved by redirecting stdout to stderr >&2, to /dev/console, /dev/null or a file.

but I read that several times and it wasn't clear it applied in my case. It's not that my command detaches, it's that I want stdout streamed, not dumped at the end :sweat_smile:
