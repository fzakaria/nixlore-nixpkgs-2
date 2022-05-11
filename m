From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flyctl: add installCheckPhase to test binary successfully runs after build
Date: Wed, 11 May 2022 04:19:16 +0000
Message-ID: <172428.rc869855682@nixpkgs.nixlore.dev>
In-Reply-To: <172428.rc869851210@nixpkgs.nixlore.dev>
References: <172428@nixpkgs.nixlore.dev> <172428.rc869851210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172428#discussion_r869855682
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

maybe i'm wrong. it works also with `version`

@Artturin  what is more correct?
