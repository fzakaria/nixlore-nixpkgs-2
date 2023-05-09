From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-22.11] netdata: backport security patches contained in 1.37.0
Date: Tue, 09 May 2023 19:07:59 +0000
Message-ID: <230758.rc1189029692@nixpkgs.nixlore.dev>
In-Reply-To: <230758.patch.fc54fec5fbd3@nixpkgs.nixlore.dev>
References: <230758@nixpkgs.nixlore.dev> <230758.patch.fc54fec5fbd3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230758#discussion_r1189029692
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/netdata/default.nix b/pkgs/tools/system/netdata/default.nix
> @@ -59,6 +60,20 @@ in stdenv.mkDerivation rec {
> [...]
> +      name = "fix-stream-authentication";
> +      url = "https://github.com/netdata/netdata/commit/811028aea2f146cc0ac2bc403f7d692add400d63.patch";
> +      hash = "sha256-Evp5EXcBrdqNwigofequALxOvmUr62hCC5YtXcvBhao=";
> +    })
> +
> +    (fetchpatch {
> +      # Fix alarm notification commands: https://github.com/netdata/netdata/pull/14064
> +      name = "fix-alarm-notification-commands";

```suggestion
      # https://github.com/netdata/netdata/pull/14064
      name = "fix-alarm-notification-commands.patch";
```
