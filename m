From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: Clean up how linux and gcc config is specified
Date: Fri, 22 Jan 2021 03:34:36 +0000
Message-ID: <107214.rc562366911@nixpkgs.nixlore.dev>
In-Reply-To: <107214.patch.892998961458@nixpkgs.nixlore.dev>
References: <107214@nixpkgs.nixlore.dev> <107214.patch.892998961458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107214#discussion_r562366911
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/default.nix b/lib/systems/default.nix
> @@ -24,8 +24,6 @@ rec {
>        # Either of these can be losslessly-extracted from `parsed` iff parsing succeeds.
>        system = parse.doubleFromSystem final.parsed;
>        config = parse.tripleFromSystem final.parsed;

```suggestion
      config = parse.tripleFromSystem final.parsed;
      platform = final.linux-kernel // { inherit (final) gcc rustc; };
```
