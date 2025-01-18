From: "fangjunzhou" <fangjunzhou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lldb: unable to find support binaries directory on darwin
Date: Sat, 18 Jan 2025 04:34:28 +0000
Message-ID: <252838.c2599522278@nixpkgs.nixlore.dev>
In-Reply-To: <252838@nixpkgs.nixlore.dev>
References: <252838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/252838#issuecomment-2599522278
X-GitHub-Login: fangjunzhou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I finally figured it out!! I've reinstalled my MacOS a few months ago and I haven't installed Xcode after that. I also haven't debug using lldb over the past few month so I didn't notice any issue. When I need to use lldb yesterday, I assume lldb works just fine on nix-darwin, however, it seems that it requires `debugserver` instead of `lldb-server` on MacOS. And as mentioned in https://github.com/NixOS/nixpkgs/issues/252838#issuecomment-2094930192, `LLDB_DEBUGSERVER_PATH` should be set to Xcode lldb `debugserver` by default.

But there's a catch, I thought `debugserver` will be installed with Xcode CLI tools as the lldb shipped with MacOS works just fine. I thought it'll also use some `debugserver` in the CLI tools. But for some reason, the `/usr/bin/lldb` doesn't use `debugserver` at all. So you have to install Xcode from App Store. After open Xcode for the first time, the default `LLDB_DEBUGSERVER_PATH` will be setup, and `lldb` on nix will use that.

So at this point lldb is still using the `debugserver` ship with Xcode. That's how my dap works a few month ago. I think ideally we should set `LLDB_DEBUGSERVER_PATH` to the `debugserver` in nixpkg similar to the environment setup in this post:
https://discourse.nixos.org/t/integrating-vadimcn-codelldb-with-neovim-on-nixos-python-module-error/56639. This will make the environment more reproducible as it won't depend on the external Xcode environment.
