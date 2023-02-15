From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meson.setupHook: prefer meson commands over ninja
Date: Wed, 15 Feb 2023 14:58:04 +0000
Message-ID: <213845.rc1107237694@nixpkgs.nixlore.dev>
In-Reply-To: <213845.patch.3dea1c240461@nixpkgs.nixlore.dev>
References: <213845@nixpkgs.nixlore.dev> <213845.patch.3dea1c240461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213845#discussion_r1107237694
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/hooks/meson.section.md b/doc/hooks/meson.section.md
> @@ -1,17 +1,25 @@
>  
>  ### Meson {#meson}
>  
> -Overrides the configure phase to run meson to generate Ninja files. To run these files, you should accompany Meson with ninja. By default, `enableParallelBuilding` is enabled as Meson supports parallel building almost everywhere.
> +Overrides the configure, check, and install phases to run `meson setup`, `meson test`, and `meson install`. For a meson-compatible build phase, you should accompany Meson with ninja. By default, `enableParallelBuilding` is enabled as Meson supports parallel building almost everywhere.

It is not really obvious to me what Meson-compatible build phase is supposed to mean. Maybe something like the following:

```suggestion
Overrides the configure, check, and install phases to run `meson setup`, `meson test`, and `meson install`.

Meson is a meta-build system so you will need a secondary build system to run the generated build files in build phase. In Nixpkgs context, you will want to accompany Meson with ninja, which provides a [setup hook](#ninja) registering a ninja-based build phase.

By default, `enableParallelBuilding` is enabled as Meson supports parallel building almost everywhere.
```
