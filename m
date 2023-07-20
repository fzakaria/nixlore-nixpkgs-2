From: "sund3RRR" <sund3RRR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workbench: init at 43.3
Date: Thu, 20 Jul 2023 18:13:36 +0000
Message-ID: <208866.c1644377637@nixpkgs.nixlore.dev>
In-Reply-To: <208866@nixpkgs.nixlore.dev>
References: <208866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208866#issuecomment-1644377637
X-GitHub-Login: sund3RRR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi guys. I just decided to try running the latest version and see what happens. 

And I would like to start with my opinion on this situation. There are many ways in the world to destroy or infect your computer. Expecially in most linux distros you can simply run `sudo rm -rf /` and destroy not only your system, but also your PC firmware, if you're unlucky.

If we talk about the `Workbench`, then the target audience of this application is not ordinary users, these are developers. Who else, if not developers, should know about caution on the Internet?

And even if we move away from this thought and keep the sandbox for greater security, as discussed above, the app lacks a warning feature to let you know it's not running in a sandbox. I decided to look at the source and saw this there:
```js
if (!Xdp.Portal.running_under_flatpak()) {
  console.error(
    "Flatpak required\nWorkbench is only meant to be run sandboxed in a specific target environment.\nBypassing this will exposes users to arbitrary code execution and breakage.",
  );
  exit(1);
}
```
Is flatpak == sandboxing?

This application is packed even without any specific patches in nix, and if you remove this limitation, then the application starts up and runs smoothly. Even if the execution of the code breaks because of the platform, this is already a problem for the packagers, not the application.

In my opinion, there are no restrictions for running a `Workbench` outside of a flatpak, if necessary, you can always screw a nixpak.

Linux has always been about freedom and choice... Is there less choice now?
