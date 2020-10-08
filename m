From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/darwin: put compiler-rt into bootstrap tarball
Date: Thu, 08 Oct 2020 02:13:47 +0000
Message-ID: <94426.c705288898@nixpkgs.nixlore.dev>
In-Reply-To: <94426@nixpkgs.nixlore.dev>
References: <94426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94426#issuecomment-705288898
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I mentioned this before on irc, but I think this is more of a bootstrapping issue

As I understand it, `clang_rt` is a required component of a clang toolchain providing "builtins", and clang may choose to compile code to call a function defined in clang_rt. In practice, we have two instances (assuming #94427 is merged): one from bootstrap tools, and one rebuilt at stage 3. We might be able to omit the bootstrap tools version until we build a new one, but I'm not in favor of this, since it means using a partial clang toolchain in the early stages. As for how it works currently, the `cc` value for the entire bootstrap process [comes from the bootstrap tarball](https://github.com/nixos/nixpkgs/blob/e8a3c739bdb4224eb7658fc3bb0e97a777ad82c7/pkgs/stdenv/darwin/default.nix#L100), so the bootstrap clang v4 with integrated compiler-rt is used from beginning to end 

> All that said I don't see a particularly big problem with adding compiler-rt.

Not sure if I made this clear, but the current bootstrap tools contain compiler-rt. I think it was removed from the generator by #39743 as part of a clang refactoring. This change is to intended to keep the structure of the current bootstrap tools.
