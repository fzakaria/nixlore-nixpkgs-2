From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-credential-oauth: init at 0.7.0
Date: Thu, 01 Jun 2023 22:47:53 +0000
Message-ID: <235464.rc1213753745@nixpkgs.nixlore.dev>
In-Reply-To: <235464.patch.94923b5c843e@nixpkgs.nixlore.dev>
References: <235464@nixpkgs.nixlore.dev> <235464.patch.94923b5c843e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235464#discussion_r1213753745
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-credential-oauth/default.nix b/pkgs/applications/version-management/git-credential-oauth/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +    owner = "hickford";
> +    repo = pname;
> +    rev = "v${version}";
> +    hash = "sha256-f12PgTtfs/S9RI8+QFROkNqccRWeIW1/YkynqvKJc7I=";
> +  };
> +
> +  vendorHash = "sha256-9X7ti3NR5MKK0MpiyTOTO+EtdMuu4/TW/diHq9FjSHY=";
> +

```suggestion
  ldflags = [
    "-s"
    "-w"
    "-X main.version=${version}"
    "-X main.commit=${src.rev}"
    "-X main.date=unknown"
  ];
```
Mimics the `main.*` ldflags exposed by GoReleaser this project uses.
See https://goreleaser.com/cookbooks/using-main.version/?h=main.version
and https://github.com/hickford/git-credential-oauth/blob/v0.7.0/main.go#L112-L120

Confusingly, only the `main.version` is used for now. Might change in the future, but no idea.
`-s` and `-w` (stripping symbols and DWARF info) are also not strictly needed, but are usually considered a default here.

Up to you if you want to add those additional ones (besides `main.version`).

You can see test the version reporting with
```bash
❯ result/bin/git-credential-oauth -verbose
git-credential-oauth 0.7.0
usage: git credential-oauth [<options>] <action>
[...]
```
