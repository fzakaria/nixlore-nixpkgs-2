From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.importApply: init
Date: Fri, 22 Sep 2023 09:37:35 +0000
Message-ID: <230588.c1731119510@nixpkgs.nixlore.dev>
In-Reply-To: <230588@nixpkgs.nixlore.dev>
References: <230588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230588#issuecomment-1731119510
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm trying to provide a better alternative to the pattern where people pass the flake `inputs` as a module argument. At that point, reuse is out of the window, so merging, checking and docs don't serve much of a purpose anymore.

I'd like to provide an alternative that is similarly convenient. We need a better pattern so that exposing a module doesn't just break by default and then require everyone to reinvent the wheel to figure out how it can be done properly.

Indeed splitting the module along one or more options instead of the lexical scope is another option, but it is a tough sell. It won't catch on as the default way of doing things. The unfortunate truth is that the blogosphere is bursting with the distrohopper archetype who just doesn't get around to exposing a module of their own, as they usually don't have a need to.
And this is how people learn. If you're doing any sort of development, these resources will be a net negative to you, as long as they keep making `inputs` a global variable.



> I think it's an anti-pattern to make modules be functions that take parameters.

I agree, but this function is only tangential to the anti-pattern. You *could* use `importApply` and the anti-pattern together, but I find this to be unlikely. For the intended purpose, the file looks just like a normal module, except with two function headers.

We can make a distinction between reasons for a function to exist. One is to bring some sort of "stable" things into scope, and the other is for invoking it multiple times for various circumstances. In other words, a distinction between dependency injection and general programming.

Indeed if general programming happens between *any* function header (including the normal module arguments) and the structures of the module system, such as the module attributes, `mkOption` arguments, etc, someone has engaged in what can almost be considered code generation - using the Nix language to generate code in the module system language.

Alternatively it can be seen as ad hoc extension of the module system. It is the module system's task to "compile" Nix to the module system, using well understood concepts. By programming your own extensions to the module system, with the explicit intent or by doing some ad hoc stuff in a module, you're adding unexpected and typically undocumented concepts to the module system, which makes it more complex and therefore worse. (And most of the time it shouldn't be necessary)

But this reasoning does not apply if it's _not_ general programming. Ignoring `with`, scope in Nix is as simple as it gets. Using a function for dependency injection is just that. It does not extend the module system with new concepts, and does not make it more complex.

I guess what you're going for is some sort of psychological argument, trying to somehow hide the capabilities of the Nix language, but I don't think that's very effective, and definitely not worth sacrificing composition for it (ie not providing a convenient alternative to global `inputs`).

Realistically there isn't much we can do about module system users resorting to general programming, `importApply` notwithstanding.
