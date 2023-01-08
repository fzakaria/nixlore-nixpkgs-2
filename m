From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitkraken: 8.9.1 -> 9.0.0
Date: Sun, 08 Jan 2023 21:34:01 +0000
Message-ID: <206240.c1374932605@nixpkgs.nixlore.dev>
In-Reply-To: <206240@nixpkgs.nixlore.dev>
References: <206240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206240#issuecomment-1374932605
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can confirm, I am getting the same error and additionally `Gtk-Message: Failed to load module "appmenu-gtk-module"`. Here is an strace. After the `fork_and_spawn` error even the strace hangs.
[strace.txt](https://github.com/NixOS/nixpkgs/files/10369545/strace.txt)

Some GTK modules seem to be accessed from `/run/current-system` and others are simply not found. But I am not sure if this is noise or part of the actual problem.
