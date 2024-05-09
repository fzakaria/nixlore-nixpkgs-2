From: "FlafyDev" <FlafyDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ```flutter build ios``` fails
Date: Thu, 09 May 2024 15:01:19 +0000
Message-ID: <243448.c2102836324@nixpkgs.nixlore.dev>
In-Reply-To: <243448@nixpkgs.nixlore.dev>
References: <243448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243448#issuecomment-2102836324
X-GitHub-Login: FlafyDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @FlafyDev I guess you can then patch that build script to `chmod` that Flutter file before signing it, but to me this approach seems unsustainable.

We are already doing it in one place in the code https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/compilers/flutter/patches/copy-without-perms.patch . It never broke so far(was created in Apr 2023 I think) and I don't see another way for solving that kind of problem.

> I think the correct approach is to get the cache out of the store, like @dvtkrlbs proposed.

I disagree. I believe artifacts shouldn't be downloaded at runtime and should be fetched together with Flutter when building it in Nix.
1. These are binaries, you'd need fhs env or to patch them at runtime. This is always annoying to deal with and brings annoying issues(especially fhs).
2. It makes more sense in Nix to have artifacts fetched while building Flutter and for Flutter to be an immutable package. We then also have more control over the resulting Flutter package, like what artifacts it'll come with. And we don't have to download anything at runtime.
3. the `buildFlutterApplication` package builder is much simpler to implement with Flutter as an immutable package.
4. uhh there are probably more reasons that I forgot

It does require a lot of work. but we already proved immutable Flutter is possible by having Flutter work great for building to Linux desktop, web, and Android (And maybe mac, never tested). And we also got `buildFlutterApplication` building for Linux desktop, web, and soon to Android as well.
