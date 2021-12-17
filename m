From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Finally handle wrappers correctly to make them invisible to applications
Date: Fri, 17 Dec 2021 15:45:29 +0000
Message-ID: <150841.c996823965@nixpkgs.nixlore.dev>
In-Reply-To: <150841@nixpkgs.nixlore.dev>
References: <150841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/150841#issuecomment-996823965
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But environmental pollution is sometimes necessary right? For instance I guess that the user may want to define `XDG_CONFIG` or other things.

Sure, if the user defines it in the user-controlled domain (e.g. their `.profile`) it's not *pollution*. It's control.

> Also, without environmental pollution it means that it would be impossible to run a program A from a program B if B did not explicitly specified it was allowed to run A. For instance image viewers would be unable to propose "open with" to open the image with the programs available on the computer. Am I missing something?

The list of installed applications viewed by a process shouldn't depend on the parent processes' packaging. So I assume that you're probably missing something.

Let's present the issue with environmental pollution with a theoretical GUI/app toolkit [TTK] that needs apps to be wrapped, just like there are some right now in Nixpkgs.

"TTK" apps expect runtime libraries. here image loaders, to be provided with some conventions:

 - A single predefined "FHS" location `/usr/lib/ttk/image-loaders/` (can't work with the nix store)
 - At locations defined in `TTK_PLUGIN_PATH` (scheme commonly used in Nixpkgs with wrappers)

Let's package "correctly" application A with the TTKWrapper and wrap it with the plugin path such that it can load additional image types, like `.ico` or `.psd` via additional libraries. `TTK_PLUGIN_PATH=/nix/store/...ttk-psd/lib/ttk/:/nix/store/...ttk-winimages/lib/ttk/:"$TTK_PLUGIN_PATH"`.

Great, application A can now open ico and psd files.

Let's package "incorrectly" application B without the TTKWrapper entirely. The application may start correctly even without any environmental manipulation. Some toolkits are resilient about that. This one will only know about the image formats built into TTK. Fine.

Now, assume that application A can open application B as a child process. Application B will inherit A's `TTK_PLUGIN_PATH`. Under these circumstances, the application B behaviour will differ from when it's used directly; it will be able to load ico and psd files, which it normally wouldn't be able to.

It may not look like a big deal, until you think about further scenarios, like a complete desktop environment made with TTK which seeds the `TTK_PLUGIN_PATH` with a lot of "plugin paths". This means that *an application* will behave differently not because of user configuration or user settings, but because of a deficiency in the packaging and encapsulation. These are side-effects.

There are actual issues, other than "eww this is impure". Using a `nix-build`'t or `nix-shell` program with mismatched `TTK_PLUGIN_PATH` ABIs will cause pain. These could also be `nix-env -i`nstalled, or installed through another mechanism from another Nixpkgs commit; e.g. import an application from unstable on your stable system.

This is not the only scenario where it happens. If a programming language runtime uses the environment to resolve dependencies, it's going to fail the same ways (I think python does that?).

Any environment change done in a wrapper to "fix" things is, in my opinion, technical debt. Furthermore, more often than not this technical debt is moved from a central core location (e.g. the toolkit) and pushed onto the unsuspecting packagers.

The solution to this, sadly, will often be to hook a (hopefully small) code change where the toolkit, or language, reads the environment for such needs, and read it from a *static well-known package-dependent location*. For example, `/nix/store/...application-B/nix-support/ttk-plugin-path`. This way if application B is executed from application A, the environment is still clean, and only B's own dependencies will be loaded.
