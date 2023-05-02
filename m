From: "keysmashes" <keysmashes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: xivauncher
Date: Tue, 02 May 2023 23:40:50 +0000
Message-ID: <229476.c1532283711@nixpkgs.nixlore.dev>
In-Reply-To: <229476@nixpkgs.nixlore.dev>
References: <229476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/229476#issuecomment-1532283711
X-GitHub-Login: keysmashes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ok. if I bisect between ec879c71aa4 (good, xivlauncher builds) and b04b334 (bad, xivlauncher does not build due to `nuget init` segfaulting), I see that ea86534 is good and 1e9a150 is bad, but trying to go further than that results in a big range where mono fails to build.

some rambling about that mono build failure
I tracked this down a bit: in e2d6e8e19d4, mono fails to build, but in `e2d6e8e19d4~` (ec879c71aa4), mono and xivlauncher build fine.

e2d6e8e19d4 is a merge commit, merging 8f57ffce3dc9a69ef168f5ba221c1602c0809e81 in; at 8f57ffce3dc9a69ef168f5ba221c1602c0809e81, mono fails to build, but at its parent 804dc945940ba1bb75994f49d6cd6397b94eb596, mono builds ok (but xivlauncher doesn't build due to the `nuget init` segfault).

the layout is something like this:
```
*   e2d6e8e19d4 (HEAD) Merge pull request #219400 from symphorien/debug_nvim Matthieu Coudron 2 weeks ago
|\
| * 8f57ffce3dc libuv: add debug output Guillaume Girol 9 weeks ago
| * 804dc945940 neovim-unwrapped: add debug output Guillaume Girol 9 weeks ago
* |   ec879c71aa4 Merge staging-next into staging github-actions[bot] 2 weeks ago
```
after much effort, I got the bisect to give me this:
```
The merge base ec879c71aa41065af101d1cce61966417e8d53c9 is bad.
This means the bug has been fixed between ec879c71aa41065af101d1cce61966417e8d53c9 and [54abe781c482f51ff4ff534ebaba77db5bd97442 5f93eceab193e255b87e06348b69148647c9d2d9 ea865346a07d965645b520478283d5f003c45227 ec879c71aa41065af101d1cce61966417e8d53c9].
```
which I interpreted as "you should run four new bisects between the merge base and those four other commits", but that turned up absolutely nothing at all. also, the last commit listed _is_ the merge base, which is [enormously confusing](https://stackoverflow.com/q/76159503/5951320).

I am way out of my depth at this point – I have no idea what could be causing the segfault during the xivlauncher build, and I don't understand why I'm unable to get git-bisect to give me anything useful. sorry to ping you, but @kuznero @mdarocha as dotnet maintainers do you have any idea what's happening here?
