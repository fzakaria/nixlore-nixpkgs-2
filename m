From: "Misterio77" <Misterio77@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] buildDartApplication: init
Date: Thu, 04 May 2023 16:53:26 +0000
Message-ID: <229770.c1535077247@nixpkgs.nixlore.dev>
In-Reply-To: <229770@nixpkgs.nixlore.dev>
References: <229770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229770#issuecomment-1535077247
X-GitHub-Login: Misterio77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the feedback, @gilice and @hacker1024! Suggestions applied (I'll push in a sec, just testing if things are stil working).

> Perhaps the name buildDartApplication instead?

I initially thought that using `Packge` would be better, as we can compile to e.g. JS (by setting `compileScript`). But I think as this is mostly targeted at packages that produce executables, I think you're right. Changed to `buildDartApplication`.

> I'm not very sold on the hooks system here. Was there a specific reason for it? It seems to discourage granularity.

I used a similar design as `buildNpmPackages`, that implements all its logic as hooks and makes the `buildNpmPackage` function simply be `mkDerivation` with build inputs and hooks passed. I think the rationale is that hooks favors composability.

> I would like to see support for the different methods of Dart compilation (AOT snapshot, JIT snapshot, kernel).

Agreed! I added `pubGetScript` with this in mind, and was even thinking about making the install hook automatically wrap the binary if it's `dart compile {aot-snapshot,jit-snapshot,kernel}`; but I ended up leaving up to the caller, for now. I'll see if I can get this implemented in a nice and overridable way.

> Shouldn't the documentation for buildFlutterApplication be in a separate PR?

Think so. I added a simple "stub" so that the dart section can at least link to it when mentioning that there's a flutter specific function. Would splitting this into a different commit be a good compromise?
