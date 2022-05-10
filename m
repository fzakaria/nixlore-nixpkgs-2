From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] make{,Binary}Wrapper: some cleanups
Date: Tue, 10 May 2022 20:04:34 +0000
Message-ID: <172366.rc869635979@nixpkgs.nixlore.dev>
In-Reply-To: <172366.rc869582298@nixpkgs.nixlore.dev>
References: <172366@nixpkgs.nixlore.dev> <172366.rc869582298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172366#discussion_r869635979
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/default.nix b/pkgs/test/default.nix
> @@ -72,6 +72,12 @@ with pkgs;
>    dhall = callPackage ./dhall { };
>  
>    makeWrapper = callPackage ./make-wrapper {};

```
~/Projects/nixpkgs master ⇡
❯ rg -F '{ }' pkgs/top-level/all-packages.nix | wc -l
10181

~/Projects/nixpkgs master ⇡
❯ rg -F '{}' pkgs/top-level/all-packages.nix | wc -l
1101
```

Also this is how it is preferred by both `nixpkgs-fmt` and `nixfmt` formatters.

So yeah, the untold convention is `{ }`, and most `{}` are done by mistake I think. It is not a huge issue though.
