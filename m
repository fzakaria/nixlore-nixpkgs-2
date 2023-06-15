From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] build-rust-{crate,package}: cleanups
Date: Thu, 15 Jun 2023 20:54:44 +0000
Message-ID: <237848.rc1231526513@nixpkgs.nixlore.dev>
In-Reply-To: <237848.patch.ddad581c0d9d@nixpkgs.nixlore.dev>
References: <237848@nixpkgs.nixlore.dev> <237848.patch.ddad581c0d9d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237848#discussion_r1231526513
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/build-rust-crate/default.nix b/pkgs/build-support/rust/build-rust-crate/default.nix
> @@ -329,7 +329,7 @@ crate_: lib.makeOverridable
>        colors = lib.attrByPath [ "colors" ] "always" crate;
>        extraLinkFlags = lib.concatStringsSep " " (crate.extraLinkFlags or [ ]);
>        edition = crate.edition or null;
> -      codegenUnits = if crate ? codegenUnits then crate.codegenUnits else 1;
> +      codegenUnits = crate.codegenUnits or (1);

```suggestion
      codegenUnits = crate.codegenUnits or 1;
```
