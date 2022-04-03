From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cross-compilation.chapter.md: give examples of all depFooBar cases
Date: Sun, 03 Apr 2022 17:33:23 +0000
Message-ID: <166991.rc841254111@nixpkgs.nixlore.dev>
In-Reply-To: <166991.patch.7dbe7487b675@nixpkgs.nixlore.dev>
References: <166991@nixpkgs.nixlore.dev> <166991.patch.7dbe7487b675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166991#discussion_r841254111
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/cross-compilation.chapter.md b/doc/stdenv/cross-compilation.chapter.md
> @@ -78,21 +78,46 @@ If both the dependency and depending packages aren't compilers or other machine-
> [...]
> +| build→ build   | build                      | build                        |
> +| build→ host    | build                      | host                         |
> +| build→ target  | build                      | target                       |
> +| host→ *        | host                       | (none)                       |
> +| host→ host     | host                       | host                         |
> +| host→ target   | host                       | target                       |
> +| target→ *      | target                     | (none)                       |
> +| target→ target | target                     | target                       |

```suggestion
| Dependency type | Dependency’s host platform | Dependency’s target platform |
|-----------------|----------------------------|------------------------------|
| build → *       | build                      | (none)                       |
| build → build   | build                      | build                        |
| build → host    | build                      | host                         |
| build → target  | build                      | target                       |
| host → *        | host                       | (none)                       |
| host → host     | host                       | host                         |
| host → target   | host                       | target                       |
| target → *      | target                     | (none)                       |
| target → target | target                     | target                       |
```
