From: "AlephNought0" <AlephNought0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VSCode is set as default for 'inode/directory'. This cannot be configured otherwise
Date: Sat, 10 Aug 2024 17:40:52 +0000
Message-ID: <259239.c2282222542@nixpkgs.nixlore.dev>
In-Reply-To: <259239@nixpkgs.nixlore.dev>
References: <259239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/259239#issuecomment-2282222542
X-GitHub-Login: AlephNought0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Considering I use vscodium (a vscode fork, which has the same behaviour in this scenario) daily without having such issues, as I set my default handler for directories to be Thunar, and do so _without changing the packaging for vscodium_.
> 
> ```
> $ xdg-mime query default inode/directory
> thunar.desktop
> ```
> 
> Misconfiguration is user error, and not a bug.

The problem happened when I installed the application without changing anything. I used vscodium-fhs so maybe this package specifically ruins something but I don't use it anymore. I really don't see how installing an application and doing nothing else is user error. I can test that specific package once again when I come home.

Just like mentioned before, the issue is that xdg-open does not search for the correct file when using a specific app, in this case it was  vscode for  Michael and vscodium-fhs for me.

Also, I don't think it's wise to change default application imperatively when it's already being done declaratively through mimeApps option.
