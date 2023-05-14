From: "bburdette" <bburdette@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tauri-mobile: init at unstable-2023-04-25
Date: Sun, 14 May 2023 16:18:03 +0000
Message-ID: <228178.c1546936473@nixpkgs.nixlore.dev>
In-Reply-To: <228178@nixpkgs.nixlore.dev>
References: <228178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228178#issuecomment-1546936473
X-GitHub-Login: bburdette
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is this the place for feedback on this?  I had problems with `cargo mobile init`.

I worked around the missing ~/.tauri-mobile by copying the folder out of the store into my home, then chmodding it until it stopped giving me errors (mainly readonly README.md).

Next issue, missing CodeLLDB extension:
```
[bburdette@HOSS:~/code/zknotes/zknotes/meh2]$ cargo mobile init
Project name (meh2):
Stylized name (Meh2):
Domain (example.com):
Detected template packs:
  [0] bevy
  [1] bevy-demo
  [2] wgpu
  [3] winit
  [4] wry
  Enter an index for a template pack above.
Template pack (0):
Generating base project...
hint: Using 'master' as the name for the initial branch. This default branch name
hint: is subject to change. To configure the initial branch name to use in all
hint: of your new repositories, which will suppress this warning, call:
hint:
hint: 	git config --global init.defaultBranch <name>
hint:
hint: Names commonly chosen instead of 'master' are 'main', 'trunk' and
hint: 'development'. The just-created branch can be renamed via this command:
hint:
hint: 	git branch -m <name>
Initialized empty Git repository in /home/bburdette/code/zknotes/zknotes/meh2/.git/
error: Failed to install CodeLLDB extension
    No such file or directory (os error 2)
```
I thought adding lldb to my flake deps might help, but it didn't fix it.

Despite this error, the template project apparently installed itself enough to compile successfully with `cargo build`, although the `.first-init` file indicates that the init process never officially finished.

I also needed to add alsa-lib to my devShell in order for compile to work.
