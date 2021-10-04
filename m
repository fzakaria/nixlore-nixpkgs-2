From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GraalVM native images unnecessarily reference the GraalVM store path
Date: Mon, 04 Oct 2021 23:16:57 +0000
Message-ID: <140544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140544
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When building a native image using `graalvm11-ce`, the produced (dynamically linked) executable will be linked against libraries in `"${graalvm11-ce.out}/lib"`, causing a runtime dependency on the entire store path. However this directory only contains symlinks to other packages.

By teaching GraalVM how to link against those libraries *directly* we would instantly save ~1GB of closure size for every dynamically linked binary produced by GraalVM since the runtime dependency would be eliminated.

The question is of course *how* doable this is. Looking at the derivation, it seems that the symlinks were introduced in the first place to counter how inflexible GraalVM is in this regard.

### Notify maintainers

@hlolli @glittershark @babariviere @ericdallo

---
GitHub: https://github.com/NixOS/nixpkgs/issues/140544
