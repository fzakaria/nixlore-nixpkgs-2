From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freshrss: patchShebangs instead of specifying interpreter at use site
Date: Sat, 15 Oct 2022 15:08:38 +0000
Message-ID: <196140.rc996318139@nixpkgs.nixlore.dev>
In-Reply-To: <196140.rc996313262@nixpkgs.nixlore.dev>
References: <196140@nixpkgs.nixlore.dev> <196140.rc996313262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196140#discussion_r996318139
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/freshrss/default.nix b/pkgs/servers/web-apps/freshrss/default.nix
> @@ -13,6 +19,8 @@ stdenvNoCC.mkDerivation rec {
>  
>    passthru.tests = nixosTests.freshrss;
>  
> +  buildInputs = [ php ];

without this `patchShebangs` doesn't know about php, and so it leaves the shebangs as `#!/usr/bin/env php`. AFAICT`patchShebangs` just crawls the PATH, so this `buildInputs` could be removed if we invoke `patchShebangs` with `PATH` like this:

```sh
PATH="${php}/bin:$PATH" patchShebangs cli/*.php app/actualize_script.php
```

i only see this pattern in a few places though: any idea what the best conventions are here?
