From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-moduls: clarify future of vend tool
Date: Mon, 02 Nov 2020 06:38:00 +0000
Message-ID: <102426.rc515764625@nixpkgs.nixlore.dev>
In-Reply-To: <102426.rc515747024@nixpkgs.nixlore.dev>
References: <102426@nixpkgs.nixlore.dev> <102426.rc515747024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102426#discussion_r515764625
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/go-modules/generic/default.nix b/pkgs/development/go-modules/generic/default.nix
> @@ -22,6 +22,7 @@
>  , deleteVendor ? false
>  # Whether to run the vend tool to regenerate the vendor directory.
>  # This is useful if any dependency contain C files.
> +# TODO: adapt to https://github.com/go-modules-by-example/index/blob/master/012_modvendor/README.md

> I'd suggest reading original PRs.

There is no clear picture forming from [PR the history](https://github.com/NixOS/nixpkgs/commits/a90d267da81b9391cf3b36e1f4286461306846fc?before=a90d267da81b9391cf3b36e1f4286461306846fc+35&branch=a90d267da81b9391cf3b36e1f4286461306846fc&path%5B%5D=pkgs&path%5B%5D=development&path%5B%5D=go-modules&path%5B%5D=generic&path%5B%5D=default.nix).

From https://github.com/NixOS/nixpkgs/pull/16017, though:

> All program dependencies are extracted to json file than can include other json dependency files **for better package reuse** and **making overrides possible**.

https://github.com/NixOS/nixpkgs/pull/16017#issuecomment-229624046

> Because of the content-addressable store, if two programs have the same dependency it **will already result in the same derivation in the store**.

But dependencies are not built independently, so what do we gain? _Reuse_ probably not. So we are left with making overrides possible. Am I correct and complete?
