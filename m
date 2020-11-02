From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-moduls: clarify future of vend tool
Date: Mon, 02 Nov 2020 06:04:22 +0000
Message-ID: <102426.rc515755301@nixpkgs.nixlore.dev>
In-Reply-To: <102426.rc515747024@nixpkgs.nixlore.dev>
References: <102426@nixpkgs.nixlore.dev> <102426.rc515747024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102426#discussion_r515755301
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

> See #93513 (comment)

Ah, I see where you are coming from, but in this comment, there seems to be a misunderstanding. The document proposes to use `GOPROXY`. The previous approach did not use `GOPROXY`.

Excerpt:

```
$ rm -rf modvendor
$ tgp=$(mktemp -d)
$ GOPROXY=file://$GOPATH/pkg/mod/cache/download GOPATH=$tgp go mod download
go: finding rsc.io/quote v1.5.2
go: finding rsc.io/sampler v1.3.0
go: finding golang.org/x/text v0.0.0-20170915032832-14c0d48ead0c
$ cp -rp $tgp/pkg/mod/cache/download/ modvendor
$ GOPATH=$tgp go clean -modcache
$ rm -rf $tgp
```
> Verify that modvendor can be used as a GOPROXY source:
```
GOPROXY=file:///home/gopher/scratchpad/modvendor_example/modvendor go run .
```
