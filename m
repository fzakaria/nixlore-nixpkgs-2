From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] turbo: add version test
Date: Sat, 11 Mar 2023 12:03:57 +0000
Message-ID: <220641.rc1133075537@nixpkgs.nixlore.dev>
In-Reply-To: <220641.patch.68c7d4da1d1f@nixpkgs.nixlore.dev>
References: <220641@nixpkgs.nixlore.dev> <220641.patch.68c7d4da1d1f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220641#discussion_r1133075537
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/turbo/default.nix b/pkgs/tools/misc/turbo/default.nix
> @@ -82,6 +84,8 @@ rustPlatform.buildRustPackage rec {
>    # Browser tests time out with chromium and google-chrome
>    doCheck = false;
>  
> +  passthru.tests = testers.testVersion { package = turbo; };

```suggestion
  passthru.tests.version = testers.testVersion { package = turbo; };
```
