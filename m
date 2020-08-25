From: "reidpr" <reidpr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] charliecloud: 0.12 -> 0.18
Date: Tue, 25 Aug 2020 14:55:32 +0000
Message-ID: <95888.rc476514051@nixpkgs.nixlore.dev>
In-Reply-To: <95888.rc476291750@nixpkgs.nixlore.dev>
References: <95888@nixpkgs.nixlore.dev> <95888.rc476291750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95888#discussion_r476514051
X-GitHub-Login: reidpr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/charliecloud/default.nix b/pkgs/applications/virtualization/charliecloud/default.nix
> @@ -1,35 +1,30 @@
> [...]
>      rev = "v${version}";
> -    sha256 = "177rcf1klcxsp6x9cw75cmz3y2izgd1hvi1rb9vc6iz9qx1nmk3v";
> +    sha256 = "0x2kvp95ld0yii93z9i0k9sknfx7jkgy4rkw9l369fl7f73ghsiq";
>    };
>  
> -  buildInputs = [ python ];
> +  nativeBuildInputs = [ autoreconfHook ];
> +  propagatedBuildInputs = [ python3 docker ] ++ (with python3Packages; [ lark-parser requests ]);

> You could check if there is a similar flag for Docker.

There's not currently, and in fact there's another layer to it: Typically we invoke it as `sudo docker`, so you don't get the user's `PATH`, you get the `PATH` configured for sudo.

This code is lines 147–156 of `lib/base.sh`, and I think that's where you would patch it.

If this flag would be useful to you, please file an upstream feature request and we can look into it. There is interest in pre-processing the shell scripts for other reasons as well (having to do with library paths), but we haven't done it yet.
