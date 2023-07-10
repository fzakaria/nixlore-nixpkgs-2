From: "cideM" <cideM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: volta node installed version not working
Date: Mon, 10 Jul 2023 14:52:20 +0000
Message-ID: <242338.c1629132757@nixpkgs.nixlore.dev>
In-Reply-To: <242338@nixpkgs.nixlore.dev>
References: <242338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/242338#issuecomment-1629132757
X-GitHub-Login: cideM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't get this to work and I don't know what else I can try.

First of all, the `volta-shim` binary detects if it's called through a symlink or not and if not, it exits with an error. Next, after installing `volta`, when you run `volta install node` it will create symlinks in `~/.volta/bin` so that all binaries (`node`, `npm`...) point at `volta-shim`. This also makes this issue harder to solve, because even if you manage to successfully wrap some command so that the missing library is discoverable at runtime, Volta will link to the original, unwrapped binaries. I assume that this is the reason why they mention in their documentation that all volta binaries need to be in the same folder. So they can link to them relatively to where the `volta` binary lives.

Lastly, I always struggle with this dynamic linking business.

Long story short, I don't think I can fix this issue. I therefore believe it might be better to mark this as not supported or broken on NixOS
