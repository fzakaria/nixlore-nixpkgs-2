From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vocal: fix build
Date: Thu, 03 Jun 2021 14:37:28 +0000
Message-ID: <125386.rc644850338@nixpkgs.nixlore.dev>
In-Reply-To: <125386.patch.01ef9faecb7e@nixpkgs.nixlore.dev>
References: <125386@nixpkgs.nixlore.dev> <125386.patch.01ef9faecb7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125386#discussion_r644850338
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/vocal/default.nix b/pkgs/applications/audio/vocal/default.nix
> @@ -61,13 +63,24 @@ stdenv.mkDerivation rec {
> [...]
>    ];
>  
> +  /*
> +    granite 6.0.0 removed about dialogs
> +    see: https://github.com/needle-and-thread/vocal/issues/483
> +  */
> +  patches = [
> +    (fetchpatch {

```suggestion
  patches = [
    # granite 6.0.0 removed about dialogs
    # see: https://github.com/needle-and-thread/vocal/issues/483
    (fetchpatch {
```
