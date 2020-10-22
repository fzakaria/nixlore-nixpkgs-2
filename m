From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] check-meta.nix: Fix message for `nix build` users as well
Date: Thu, 22 Oct 2020 14:55:48 +0000
Message-ID: <101367.c714551999@nixpkgs.nixlore.dev>
In-Reply-To: <101367@nixpkgs.nixlore.dev>
References: <101367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101367#issuecomment-714551999
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```nix
> {
>   inputs.nixpkgs.url = "https://nixos.org/channels/nixos-20.09/nixexprs.tar.xz";
>   outputs = { self, nixpkgs }: {
>     defaultPackage.x86_64-linux = import nixpkgs {
>       system = "x86_64-linux";
>       config.allowUnfree = true;
>     };
>   };
> }
> ```

This is indeed worth knowing, but I think it's too much information to put on a trace message like here. However, regarding:

> I don't think nixpkgs should point flakes users to `--impure` as this breaks caching. It is convenient for sure, but it isn't a proper solution.

It depends on what you define as "proper". The use case I had in mind, (which was not specific enough indeed) is testing updates via e.g `nix build .#zoom-us` or `nix profile install nixpkgs#zoom-us`. I've adjusted the trace message according to your recommendation - it recommends not using `--impure` and it mentions it's an issue specific to `#` flakes syntax.
