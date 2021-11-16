From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add a simple builder for merging self-contained NixOS modules
Date: Tue, 16 Nov 2021 23:09:08 +0000
Message-ID: <145507.rc750733832@nixpkgs.nixlore.dev>
In-Reply-To: <145507.patch.dab9defd7df8@nixpkgs.nixlore.dev>
References: <145507@nixpkgs.nixlore.dev> <145507.patch.dab9defd7df8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145507#discussion_r750733832
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/special/mergeNixOSModules.section.md b/doc/builders/special/mergeNixOSModules.section.md
> @@ -0,0 +1,46 @@
> +# mergeNixOSModules {#sec-merge-nixos-modules}
> +
> +Merge multiple NixOS modules and configuration files in to a single-file module.
> +
> +This is for NixOS configuration files being written to servers during creation, intended for merging configuration snippets which describe the hardware properties of the host.

We need to be upfront about limitations so that newcomers don't use this if they don't have to.

```suggestion
This is for deployment automation that requires you to work with a single file. In any other situation, plain `imports = [ /*...*/ ]` is the ideal solution for merging modules. Unlike `imports`, `serializeModules` works at the file level instead of the Nix language level, so it will not preserve the meaning of path expressions. The modules must avoid Nix expressions like `./by-relative-path.conf` or rely on your automation to provide such files where the serialized modules will be copied to.

An example application is where NixOS configuration files need to be written to servers during creation, intended for merging configuration snippets which describe the hardware properties of the host.
```

It also does not support non-file module references, but I think that fact is sufficiently implied by "works at the file level".
