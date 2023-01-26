From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: win-virtio erased
Date: Thu, 26 Jan 2023 17:20:08 +0000
Message-ID: <211106.c1405340532@nixpkgs.nixlore.dev>
In-Reply-To: <211106@nixpkgs.nixlore.dev>
References: <211106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211106#issuecomment-1405340532
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The packages is in the systemPackages of config file, is this not enough?

That would be enough.

However, if you reference an output path directly via its Nix store path, you still run the risk of it disappearing on you because of updates.

Say you reference win-virtio in your system closure and it evals to `/nix/store/aaa-win-virtio-0.1.196-1`. That path will only stay alive as long as your system closure is alive. If you decide to update a month down the line, the win-virtio derivation will likely have an entirely different hash because at least one of its (transitive) dependencies changed. `/nix/store/bbb-win-virtio-0.1.196-1` for example.  
If the old generation referencing `aaa` was cleaned up using i.e. `--delete-older-than`, there is no longer a root protecting it from being GC'd. `bbb` will still be alive because it's part of your current closure but it too will be freed if you update at some later point.

Output paths are not guaranteed to be stable. Quite the opposite is the case!

The reason it might not be removed in `nix-env` is that you're either not updating it or not removing old generations; thus keeping a GC root on it alive.

You should instead reference a path like `/run/current-system/sw/share/whereveritis/whateveryouwant` instead.
