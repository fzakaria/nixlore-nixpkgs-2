From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/system-path: convert environment.systemPackages to an attrset
Date: Tue, 16 Jan 2024 11:54:31 +0000
Message-ID: <255086.rc1453323604@nixpkgs.nixlore.dev>
In-Reply-To: <255086.patch.2efad5a9dfb3@nixpkgs.nixlore.dev>
References: <255086@nixpkgs.nixlore.dev> <255086.patch.2efad5a9dfb3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255086#discussion_r1453323604
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2405.section.md b/nixos/doc/manual/release-notes/rl-2405.section.md
> @@ -18,6 +18,23 @@ In addition to numerous new and upgraded packages, this release has the followin
>  
>  - Julia environments can now be built with arbitrary packages from the ecosystem using the `.withPackages` function. For example: `julia.withPackages ["Plots"]`.
>  
> +- It is now possible to use attribute sets to add packages to `environment.systemPackages`.
> +  The advantage of this compared to the existing list-based syntax is that it allows you to
> +  use the module system to override existing packages (disable them, override them, change the outputs to be installed, etc).
> +  This change is backwards compatible, but we might deprecate the list syntax in a future release.

```suggestion
  This change is backwards compatible, unless the configuration relies on a specific ordering of packages. We might deprecate the list syntax in a future release.
```

Suppose I want `util-linux` for obvious reasons, but I also want my own custom `mount` executable from a custom package. How do I achieve that? After reading this, it
d looks like I'm stuck, or I'd have to meddle with the `util-linux` definition. I think this also needs to reference the priority option.

Please describe an alternative to list ordering here and in the option doc.
