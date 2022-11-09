From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bpftools: fix build on ppc64le
Date: Wed, 09 Nov 2022 21:37:22 +0000
Message-ID: <198587.rc1018437434@nixpkgs.nixlore.dev>
In-Reply-To: <198587.patch.eeda27d0f2e0@nixpkgs.nixlore.dev>
References: <198587@nixpkgs.nixlore.dev> <198587.patch.eeda27d0f2e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198587#discussion_r1018437434
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/bpftools/default.nix b/pkgs/os-specific/linux/bpftools/default.nix
> @@ -15,7 +15,12 @@ stdenv.mkDerivation rec {
>      sha256 = "sha256-xDalSMcxLOb8WjRyy+rYle749ShB++fHH9jki9/isLo=";
>    };
>  
> -  patches = [ ./strip-binary-name.patch ];
> +  patches = [
> +    ./strip-binary-name.patch
> +  ] ++ lib.optionals stdenv.hostPlatform.isPower64 [

```suggestion
```
lets make sure this continue to works in the future
