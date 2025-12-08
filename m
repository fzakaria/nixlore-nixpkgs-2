From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/module-system: Introduce concepts
Date: Mon, 08 Dec 2025 09:26:21 +0000
Message-ID: <240531.rc2597787943@nixpkgs.nixlore.dev>
In-Reply-To: <240531.rc1246750893@nixpkgs.nixlore.dev>
References: <240531@nixpkgs.nixlore.dev> <240531.rc1246750893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240531#discussion_r2597787943
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/module-system/module-system.chapter.md b/doc/module-system/module-system.chapter.md
> @@ -1,14 +1,207 @@
> [...]
> +
> +
> +The following diagram shows the data flows that occur within a module system evaluation.
> +
> +Multiplicity is not modeled. For example `.options -> options` is a many-to-many transformation where any option declaration can affect any option.
> +
> +```mermaid
> +flowchart TD

Interesting, just discovered this mermaid chart. 
I also made an ascii chart in the past:

I wonder if this is more understandable, although it has less details and is maybe not as "correct"

```bash
                          ┌─────────────────────────────────────┐
                          │     ALL MODULE SOURCES (Polymorph)  │
                          └─────────────────────────────────────┘
                                        │
                      Recursively collect & filter disabled modules
                                        ▼
                          ┌───────────────────────────────────────┐
                          │     ENABLED MODULE SET (Uniform)      │
                          └───────────────────────────────────────┘
                                        │
                      ┌─────────────────┴────────────────┐
                      ▼                                  ▼
         ┌────────────────────────┐       ┌────────────────────────────┐     ┌────────────────────────────┐
         │  OPTION DECLARATIONS   │◄─────►│ CONFIGURATION DEFINITIONS  │ ──► │   UNMATCHED DEFINITIONS    │
         └────────────────────────┘       └────────────────────────────┘     └────────────────────────────┘
                      │                                 │                               │
         Declarations from all modules      Definitions from all modules                │
                      │                                 │                               │
         are **merged**, yields final  type are **merged**, based on final type   are **merged**, with freeform.type.merge
                      ▼                                 ▼                               ▼
                ┌──────────────────────────────────────────────────────────────────────────────┐
                │                               Final MERGING                                  │
                │ - Merge declarations → final type       (typeMerge = a: b: ...)              │
                │ - Use final type to merge config values (merge = lof: defs: ...)             │
                └──────────────────────────────────────────────────────────────────────────────┘
                                                        │
                                                        ▼
                                        ┌────────────────────────────────┐
                                        │  FINAL CONFIGURATION RESULT    │
                                        └────────────────────────────────┘
```
