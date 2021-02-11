From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tektoncd-cli: cleanup
Date: Thu, 11 Feb 2021 16:35:18 +0000
Message-ID: <112755.rc574648472@nixpkgs.nixlore.dev>
In-Reply-To: <112755.rc574619941@nixpkgs.nixlore.dev>
References: <112755@nixpkgs.nixlore.dev> <112755.rc574619941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112755#discussion_r574648472
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/tektoncd-cli/default.nix b/pkgs/applications/networking/cluster/tektoncd-cli/default.nix
> @@ -13,35 +13,43 @@ buildGoModule rec {
> [...]
> -    mkdir -p "$out/share/man/man1"
> -    cp docs/man/man1/* "$out/share/man/man1"
> +  preCheck = ''
> +    sed -i "s/dev/${version}/" pkg/cmd/version/testdata/TestGetVersions-*.golden
> +  '';
> +
> +  postInstall = ''
> +    install -D -m 644 docs/man/man1/* -t $out/man/man1

I think that's worked
```
 result ⇒ /nix/store/sz1dx4w37g1f07prnvfmsf3d1lzxiqqk-tektoncd-cli-0.16.0
├──  bin
│  └──  tkn
└──  share
   ├──  bash-completion
   │  └──  completions
   │     └──  tkn.bash
   ├──  fish
   │  └──  vendor_completions.d
   │     └──  tkn.fish
   ├──  man
   │  └──  man1
   │     ├──  tkn-clustertask-delete.1.gz
   │     ├──  tkn-clustertask-describe.1.gz
```
