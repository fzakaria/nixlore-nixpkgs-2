From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/mandoc: manpath and makewhatis fixes
Date: Mon, 07 Aug 2023 12:03:15 +0000
Message-ID: <246923.rc1285772458@nixpkgs.nixlore.dev>
In-Reply-To: <246923.patch.0b97d33041cd@nixpkgs.nixlore.dev>
References: <246923@nixpkgs.nixlore.dev> <246923.patch.0b97d33041cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246923#discussion_r1285772458
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/mandoc.nix b/nixos/modules/misc/mandoc.nix
> @@ -17,13 +18,14 @@ in {
> [...]
> +          i. e. the directories where {manpage}`man(1)`
>            looks for section-specific directories of man pages.
>            You only need to change this setting if you want extra man pages
>            (e. g. in non-english languages). All values must be strings that
>            are a valid path from the target prefix (without including it).
> -          The first value given takes priority.
> +          The first value given takes priority. Note that this is not
> +          adding manpath in {manpage}`man.conf(5)`.

```suggestion
          The first value given takes priority. Note that this will not
          add manpath directives to {manpage}`man.conf(5)`.
```
