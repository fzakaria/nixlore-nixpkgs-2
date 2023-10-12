From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/module-system: Introduce concepts
Date: Thu, 12 Oct 2023 13:54:12 +0000
Message-ID: <240531.rc1356868695@nixpkgs.nixlore.dev>
In-Reply-To: <240531.rc1246731792@nixpkgs.nixlore.dev>
References: <240531@nixpkgs.nixlore.dev> <240531.rc1246731792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240531#discussion_r1356868695
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/module-system/module-system.chapter.md b/doc/module-system/module-system.chapter.md
> @@ -1,14 +1,207 @@
> [...]
> +
> +The module system provides its caller with _all_ the options and their values. It is up to the [application] to assign meaning to the options and to pick options (typically one option) that represents the value of the entire configuration.
> +
> +### Module {#module-system-concept-module}
> +
> +
> +
> +A module is a function that produces part of the configuration.

> goes against the intuition

That intuition is not a good starting point, and I don't think reference documentation is a good place to dispel all "wrong" intuitions.
I'd only do that if newcomers come with wrong preconceptions, such as "`=` is assignment". This is nowhere near that level.

Perhaps this sentence is more useful when referencing the module arguments and their use.
That's getting a bit ahead of the more mechanical explanation that follows, but maybe that's what the reader needs.

```suggestion
A module is a function that produces part of the configuration. The module arguments give the module access to the final configuration, to allow it to perform configuration logic.
```
