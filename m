From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] runInMkShell: init
Date: Sun, 15 Oct 2023 09:19:38 +0000
Message-ID: <256153.rc1359840096@nixpkgs.nixlore.dev>
In-Reply-To: <256153.patch.b379d66960b8@nixpkgs.nixlore.dev>
References: <256153@nixpkgs.nixlore.dev> <256153.patch.b379d66960b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256153#discussion_r1359840096
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/special/runinmkshell.section.md b/doc/builders/special/runinmkshell.section.md
> @@ -0,0 +1,64 @@
> +# pkgs.runInMkShell {#sec-pkgs-runInMkShell}

Not quite happy about the name.
- `runIn` is a prefix that was also used for `runInLinuxVM`, but this is not a derivation wrapper that runs the wrapped builder as part of its builder.
- `MkShell` would suggest that it's specific to that function, but it's more general.
- `mk` used to be for functions that are "data constructors"; functions that return their arguments in a specific, checked form.

Maybe not the best suggestion, but here's one:

```suggestion
# pkgs.buildShell {#sec-pkgs-buildShell}
```
