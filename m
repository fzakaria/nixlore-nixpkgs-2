From: "rrbutani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages_latest: move to aliases.nix
Date: Thu, 04 May 2023 17:09:36 +0000
Message-ID: <229852.rc1185289155@nixpkgs.nixlore.dev>
In-Reply-To: <229852.patch.9a7f2b9d3c51@nixpkgs.nixlore.dev>
References: <229852@nixpkgs.nixlore.dev> <229852.patch.9a7f2b9d3c51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229852#discussion_r1185289155
X-GitHub-Login: rrbutani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -15547,7 +15547,7 @@ with pkgs;
>    lld_15 = llvmPackages_15.lld;
>    lld_16 = llvmPackages_16.lld;
>  
> -  lldb = llvmPackages_latest.lldb;
> +  lldb = lldb_14;

`lldb` was [an outlier](https://github.com/NixOS/nixpkgs/pull/116736) in that unlike the other tool aliases (`clang`, `lld`, etc) it pointed to `llvmPackages_latest` instead of `llvmPackages`.

I believe the motivation (#99365) was to have a newer `lldb` version by default; if we're planning to bump `llvmPackages` more aggressively I think we can safely set this to:

```suggestion
  lldb = llvmPackages.lldb;
```
Though this would mean that for now `lldb` in nixpkgs will go backwards from v14 to v11/v12 (depending on platform); I'm not sure if that's acceptable.
