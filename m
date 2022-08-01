From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [22.05] unbound: fix CVE-2022-30698 and CVE-2022-30699
Date: Mon, 01 Aug 2022 19:51:48 +0000
Message-ID: <184579.rc934862945@nixpkgs.nixlore.dev>
In-Reply-To: <184579.patch.408c3e304991@nixpkgs.nixlore.dev>
References: <184579@nixpkgs.nixlore.dev> <184579.patch.408c3e304991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184579#discussion_r934862945
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/unbound/default.nix b/pkgs/tools/networking/unbound/default.nix
> @@ -107,6 +108,15 @@ stdenv.mkDerivation rec {
>  
>    doCheck = true;
>  
> +  patches = [
> +    # Fix CVE-2022-30698 and CVE-2022-30699
> +    (fetchpatch {
> +      url = "https://github.com/NLnetLabs/unbound/commit/f6753a0f1018133df552347a199e0362fc1dac68.patch";

```suggestion
      name = "CVE-2022-30698.CVE-2022-30699.patch";
      url = "https://github.com/NLnetLabs/unbound/commit/f6753a0f1018133df552347a199e0362fc1dac68.patch";
```

Give vulnix a chance at detecting the fix.
