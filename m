From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] busybox: Add a fix for CVE-2021-28831
Date: Mon, 03 May 2021 16:31:25 +0000
Message-ID: <121578.rc625208932@nixpkgs.nixlore.dev>
In-Reply-To: <121578.patch.fc7e0cf32c27@nixpkgs.nixlore.dev>
References: <121578@nixpkgs.nixlore.dev> <121578.patch.fc7e0cf32c27@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121578#discussion_r625208932
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/busybox/default.nix b/pkgs/os-specific/linux/busybox/default.nix
> @@ -64,6 +67,10 @@ stdenv.mkDerivation rec {
>  
>    patches = [
>      ./busybox-in-store.patch
> +    (fetchpatch {
> +      url = "https://git.busybox.net/busybox/patch/?id=f25d254dfd4243698c31a4f3153d4ac72aa9e9bd";

```suggestion
      name = "CVE-2021-28831.patch";
      url = "https://git.busybox.net/busybox/patch/?id=f25d254dfd4243698c31a4f3153d4ac72aa9e9bd";
```

Giving the patch a name makes tracking fixed CVEs easier.
