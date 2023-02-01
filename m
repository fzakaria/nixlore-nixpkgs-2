From: "MathiasSven" <MathiasSven@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Apps launched by xdg-open can misbehave when called from FHS envs or wrapped programs
Date: Wed, 01 Feb 2023 11:03:15 +0000
Message-ID: <160923.c1411872545@nixpkgs.nixlore.dev>
In-Reply-To: <160923@nixpkgs.nixlore.dev>
References: <160923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160923#issuecomment-1411872545
X-GitHub-Login: MathiasSven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that when I tried using this option `xdgOpenUsePortal = true` it fixed my issue where I couldn't open links from within `vscode-fhs` however now I had problems using `xdg-open` command from the terminal normally, which also made so some python application wouldn't open an image because it relied on this command. As an example:
```
~ ✦ ❯ xdg-open background.png
(objectpath '/org/freedesktop/portal/desktop/request/1_11449/t',)

~ ✦ ❯ 
```
No image would open and I would just get that printed to `stderr`. Turning this option off and logging off and back on solved the issue but then I am back to not being able to open links in FHS. I am not really sure how but it seems this option messes up with my non FHS environment.
