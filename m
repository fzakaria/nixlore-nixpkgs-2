From: "danth" <danth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/starship: init
Date: Mon, 03 Jan 2022 14:39:31 +0000
Message-ID: <149423.c1004137265@nixpkgs.nixlore.dev>
In-Reply-To: <149423@nixpkgs.nixlore.dev>
References: <149423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149423#issuecomment-1004137265
X-GitHub-Login: danth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pennae

I don't particularly like how this test is written. I couldn't find a way to run each shell interactively using `machine.execute`, while being able to check its output for the presence of a Starship prompt, so I resorted to having the commands typed into a TTY. In order to keep each shell's output separate, I had to use `script` to record it to a file which is then read by `grep` after the shell is closed. It seems that the file is not always fully written before the `grep` command runs, so the test sometimes fails because the prompt was not seen.

I could split this into three separate tests, one for each shell, with the test shell set as default so that it appears after login. Then the TTY can be directly scanned for Starship's prompt. That would also have the benefit of testing each shell's configuration in isolation. I originally avoided this because I thought running three separate VM tests just for Starship might use a lot of computational resources.

What would you recommend?
