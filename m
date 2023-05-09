From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-22.11] netdata: backport security patches contained in 1.37.0
Date: Tue, 09 May 2023 19:07:44 +0000
Message-ID: <230758.rc1189029457@nixpkgs.nixlore.dev>
In-Reply-To: <230758.patch.fc54fec5fbd3@nixpkgs.nixlore.dev>
References: <230758@nixpkgs.nixlore.dev> <230758.patch.fc54fec5fbd3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230758#discussion_r1189029457
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/netdata/default.nix b/pkgs/tools/system/netdata/default.nix
> @@ -59,6 +60,20 @@ in stdenv.mkDerivation rec {
>      # Avoid build-only inputs in closure leaked by configure command:
>      #   https://github.com/NixOS/nixpkgs/issues/175693#issuecomment-1143344162
>      ./skip-CONFIGURE_COMMAND.patch
> +
> +    (fetchpatch {
> +      # Fix stream authentication: https://github.com/netdata/netdata/pull/14063
> +      name = "fix-stream-authentication";

Having `.patch` in the name was right. I don't like having the redundant title there, maybe you can think of something better to go beside the link that isn't just the title?

```suggestion
      # https://github.com/netdata/netdata/pull/14063
      name = "fix-stream-authentication.patch";
```
