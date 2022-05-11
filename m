From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flyctl: add installCheckPhase to test binary successfully runs after build
Date: Wed, 11 May 2022 04:17:00 +0000
Message-ID: <172428.rc869854910@nixpkgs.nixlore.dev>
In-Reply-To: <172428.rc869851210@nixpkgs.nixlore.dev>
References: <172428@nixpkgs.nixlore.dev> <172428.rc869851210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172428#discussion_r869854910
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/flyctl/default.nix b/pkgs/development/web/flyctl/default.nix
> @@ -32,9 +32,14 @@ buildGoModule rec {
> [...]
>  
>    postCheck = ''
> -    go test ./... -ldflags="-X 'github.com/superfly/flyctl/internal/buildinfo.buildDate=1970-01-01T00:00:00+0000'"
> +    go test ./... -ldflags="-X 'github.com/superfly/flyctl/internal/buildinfo.buildDate=1970-01-01T00:00:00Z'"
>    '';
>  
> +  passthru.tests.version = testers.testVersion {
> +    package = flyctl;

that works

```
[nix-shell:~/.cache/nixpkgs-review/pr-172428-2]$ nix-build nixpkgs/ -A flyctl.tests
this derivation will be built:
  /nix/store/l5sbn1jyb88pqgzmnpj960kxy2z9hw2g-flyctl-0.0.323-test-version.drv
building '/nix/store/l5sbn1jyb88pqgzmnpj960kxy2z9hw2g-flyctl-0.0.323-test-version.drv'...
flyctl v0.0.323 linux/amd64 Commit: v0.0.323 BuildDate: 1970-01-01T00:00:00Z
/nix/store/knwy3jq2d906dbp5mlc36x3qyj45ai4y-flyctl-0.0.323-test-version
```

`version` is not known in `passthru.tests` context from the package
