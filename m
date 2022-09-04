From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vapoursynth: fix darwin build
Date: Sun, 04 Sep 2022 04:28:03 +0000
Message-ID: <189446.c1236257357@nixpkgs.nixlore.dev>
In-Reply-To: <189446@nixpkgs.nixlore.dev>
References: <189446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189446#issuecomment-1236257357
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This whole thing became a "I can make it compile, but it's actually broken". So with vapoursynth itself compiling:

```
nix-shell -I nixpkgs=. -p '(vapoursynth.withPlugins [ffms])'
```

results in failures about unavailable patchelf since it wasn't explicitly declared and came with the environment.
Making that explicit and the patchelf blocks disabled on macos, I get:

```
Builder called die: Cannot wrap '/nix/store/3n61iziy913km8jwiv6zw90kajfknycy-vapoursynth-59-with-plugins/bin/.vspipe-wrapped' because it is not an executable file
```

But that requires tracing a few issues. I think I'll give up at this point and let someone continue the fixing in the future.
Happy to help testing.
