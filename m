From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xneur: fix build with gcc10
Date: Sat, 08 May 2021 05:59:14 +0000
Message-ID: <122154.rc628706586@nixpkgs.nixlore.dev>
In-Reply-To: <122154.patch.bab57833d082@nixpkgs.nixlore.dev>
References: <122154@nixpkgs.nixlore.dev> <122154.patch.bab57833d082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122154#discussion_r628706586
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/xneur/default.nix b/pkgs/applications/misc/xneur/default.nix
> @@ -21,6 +21,14 @@ stdenv.mkDerivation {
>      gst_all_1.gst-plugins-base gst_all_1.gst-plugins-good
>    ];
>  
> +  patches = [
> +    (fetchpatch {
> +      name = "gcc-10.patch";
> +      url = "https://salsa.debian.org/debian/xneur/-/raw/da38ad9c8e1bf4e349f5ed4ad909f810fdea44c9/debian/patches/gcc-10.patch";
> +      sha256 = "0sgwb6iab5i9krar22g90rm294c3a99hlnszyr5gca9fbqqcrb95";

```suggestion
      sha256 = "0pc17a4sdrnrc4z7gz28889b9ywqsm5mzm6m41h67j2f5zh9k3fy";
```
fetchpatch will do additional normalization
