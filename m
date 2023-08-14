From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/install-tools: Add manpages to packages instead of seperating them
Date: Mon, 14 Aug 2023 22:14:57 +0000
Message-ID: <248701.rc1294019029@nixpkgs.nixlore.dev>
In-Reply-To: <248701.patch.307da96e176c@nixpkgs.nixlore.dev>
References: <248701@nixpkgs.nixlore.dev> <248701.patch.307da96e176c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248701#discussion_r1294019029
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/contributing-to-this-manual.chapter.md b/nixos/doc/manual/contributing-to-this-manual.chapter.md
> @@ -6,31 +6,104 @@ You can quickly check your edits with the following:
> [...]
> +### Paths, NixOS options, environment variables {#ssec-contributing-nixos-tools-options-and-environment}
> +
> +Constant paths should be marked with `Pa`, NixOS options with `Va`, and environment variables with `Ev`.
> +
> +Generated paths, e.g. `result/bin/run-hostname-vm` (where `hostname` is a variable or arguments) should be marked as `Ql` inline literals with their variable components marked appropriately.
> +
> + - Taking `hostname` from an argument become `.Ql result/bin/run- Ns Ar hostname Ns -vm`
> + - Taking `hostname` from a variable otherwise defined becomes `.Ql result/bin/run- Ns Va hostname Ns -vm`

```suggestion
 - When `hostname` refers to an argument, it becomes `.Ql result/bin/run- Ns Ar hostname Ns -vm`
 - When `hostname` refers to a variable, it becomes `.Ql result/bin/run- Ns Va hostname Ns -vm`
```

"Take from an argument" seems very dissonant to me. Taking involves some distance, which makes me think of the parameter instead of the argument.
Also fixes a typo.
