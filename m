From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] module system: Improve error messages around faulty imports
Date: Sun, 16 Apr 2023 17:06:41 +0000
Message-ID: <197547.rc1167977694@nixpkgs.nixlore.dev>
In-Reply-To: <197547.rc1165209921@nixpkgs.nixlore.dev>
References: <197547@nixpkgs.nixlore.dev> <197547.rc1165209921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197547#discussion_r1167977694
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/module-system/module-system.chapter.md b/doc/module-system/module-system.chapter.md
> @@ -0,0 +1,69 @@
> [...]
> +Using `extendModules` a few times has no performance impact as long as you only reference the final `options` and `config`.
> +If you do reference multiple `config` (or `options`) from before and after `extendModules`, performance is the same as with multiple `evalModules` invocations, because the new modules' ability to override existing configuration fundamentally requires a new fixpoint to be constructed.
> +
> +This is also available as a module argument.
> +
> +#### `_module` {#module-system-lib-evalModules-return-value-_module}
> +
> +A portion of the configuration tree which is elided from `config`. It contains some values that are mostly internal to the module system implementation.

This is tech debt until the markdown migration is complete and we can show the `_module` docs again.
Internal-ness has been debated.
