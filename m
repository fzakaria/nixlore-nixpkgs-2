From: "AleXoundOS" <AleXoundOS@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nixosTest`: How to get `stdout`/`stderr` as they come during a `execute` or `succeed`?
Date: Mon, 06 Mar 2023 15:34:42 +0000
Message-ID: <219352.c1456358744@nixpkgs.nixlore.dev>
In-Reply-To: <219352@nixpkgs.nixlore.dev>
References: <219352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/219352#issuecomment-1456358744
X-GitHub-Login: AleXoundOS
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What I do not like about `>&2` is that this is a change to the command itself, rather than outputs routing on the test-driver side.

> rename succeed to readStdout

The first idea that came to mind about improving the `nixosTest` interface was to add an optional parameter to `succeed` function, to control `stdout`/`stderr` outputs routing.

`readStdout` may be indeed closer to conventional programming. But on the other hand, we need to think twice before introducing more methods and deprecating something...
