From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetchgit: allow disabling cone mode for sparse checkouts
Date: Thu, 04 Aug 2022 19:47:07 +0000
Message-ID: <185150.rc938189860@nixpkgs.nixlore.dev>
In-Reply-To: <185150.rc938183219@nixpkgs.nixlore.dev>
References: <185150@nixpkgs.nixlore.dev> <185150.rc938183219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185150#discussion_r938189860
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchgit/default.nix b/pkgs/build-support/fetchgit/default.nix
> @@ -77,7 +78,7 @@ stdenvNoCC.mkDerivation {
>    else
>      lib.fakeSha256;

So I'm thinking this right below the `deepClone -> leaveDotGit` assert:
```nix
assert nonConeMode -> (sparseCheckout != "");
```

Do you think that's good, or should I add a message like the `md5` assert?
