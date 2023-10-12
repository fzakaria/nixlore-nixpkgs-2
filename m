From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/module-system: Introduce concepts
Date: Thu, 12 Oct 2023 13:40:33 +0000
Message-ID: <240531.rc1356845185@nixpkgs.nixlore.dev>
In-Reply-To: <240531.rc1246726054@nixpkgs.nixlore.dev>
References: <240531@nixpkgs.nixlore.dev> <240531.rc1246726054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240531#discussion_r1356845185
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/module-system/module-system.chapter.md b/doc/module-system/module-system.chapter.md
> @@ -1,14 +1,207 @@
> [...]
> +
> +### Module {#module-system-concept-module}
> +
> +
> +
> +A module is a function that produces part of the configuration.
> +
> +A module can be written using multiple, similar [syntaxes](#module-syntax), which are converted internally to the most general syntax, which is a function that returns an attribute set with specific attribute names.

I would consider the _representation_ of a module to be the most general form, as in "all modules are representable as functions that return `{ config, options, meta }` etc".

Here's an alternative way of saying this:

```suggestion
The most general representation of a module is a function that returns an attribute set containing specific attributes such as `options` and `config`, but as a user of the module system, you may write modules using more convenient [syntaxes](#module-syntax).
```
