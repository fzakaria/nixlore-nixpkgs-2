From: "mpickering" <mpickering@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Documentation of "Specifying Dependencies" could be better
Date: Wed, 03 Jun 2020 07:35:22 +0000
Message-ID: <89389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89389
X-GitHub-Login: mpickering
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The section of the documentation of ["Specifying Dependencies"](https://nixos.org/nixpkgs/manual/#ssec-stdenv-dependencies) is full of jargon which doesn't help explain simple concepts in dependency specification. For example, consider the first sentence of the definition of `nativeBuildInputs`. 

> A list of dependencies whose host platform is the new derivation's build platform, and target platform is the new derivation's host platform. This means a -1 host offset and 0 target offset from the new derivation's platforms.

The key detail only then follows in the next paragraph

> These are programs and libraries used at build-time that

In general this whole section of the manual is filled with too much detail for the user who is not familiar with cross-compilation. I am not sure what the ASCII typing rules are also supposed to show me, from a packaging point of view I want an english description firstly about what the different fields are, which is already buried under this section.

What is important from a packaging perspective is that

1. `nativeBuildInputs` is for dependencies which are only needed at build-time
2. `buildInputs` is needed for dependencies which are needed at run-time.

Concrete suggestions for improvement

* Move everything in the introduction after "It is important to note" into the section to do with cross-compilation. 
* Delete the jargon at the start of all the definitions of `nativeBuildInputs` and so on. Move it into another section if it is really important to understand.
* Add some examples of typical `nativeBuildInputs` and `buildInputs`. For example, a typical `nativeBuildInput` is `pkgconfig`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/89389
