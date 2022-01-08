From: "angerman" <angerman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell packages with separate bin outputs fail due to a reference cycle on aarch64-darwin
Date: Sat, 08 Jan 2022 09:35:57 +0000
Message-ID: <140774.c1007923220@nixpkgs.nixlore.dev>
In-Reply-To: <140774@nixpkgs.nixlore.dev>
References: <140774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140774#issuecomment-1007923220
X-GitHub-Login: angerman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

*if* you need to access `data`, build a wrapper script around your executable, and configure your `DATA` path through some env var. If you need to look it up relative to your executable, we can do this today on most operating systems. GHC has the same issue, it needs to lookup it `lib` path.

Baking in paths breaks relocatability. It's a bad, bad, idea.  The only case where I have some sympathy for this is again operating systems that can't find their executables absolute path. If you are a distribution that ends up splitting bin and lib or share apart anyway, you'll need to pass that information to the executable one way or the other. A common way to do this is to wrap the executable in a shell script with an ENV var telling the executable where to find it's data dir.

Again, the `Paths_` module is a terrible solution.
