From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lkl: mark it as broken on i686-linux
Date: Thu, 18 May 2023 23:03:39 +0000
Message-ID: <232702.rc1198379736@nixpkgs.nixlore.dev>
In-Reply-To: <232702.patch.2197e0cbd6d7@nixpkgs.nixlore.dev>
References: <232702@nixpkgs.nixlore.dev> <232702.patch.2197e0cbd6d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232702#discussion_r1198379736
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/lkl/default.nix b/pkgs/applications/virtualization/lkl/default.nix
> @@ -81,6 +81,7 @@ stdenv.mkDerivation rec {
>      homepage    = "https://github.com/lkl/linux/";
>      platforms   = platforms.linux; # Darwin probably works too but I haven't tested it
>      license     = licenses.gpl2;
> +    broken      = [ "i686-linux" ]; # No one really maintain it on i686 and it blocks all NixOS tests.

```suggestion
    broken      = stdenv.isi686; # No one really maintain it on i686 and it blocks all NixOS tests.
```
