From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] charliecloud: 0.12 -> 0.18
Date: Wed, 26 Aug 2020 17:47:29 +0000
Message-ID: <95888.rc477479347@nixpkgs.nixlore.dev>
In-Reply-To: <95888.rc476291750@nixpkgs.nixlore.dev>
References: <95888@nixpkgs.nixlore.dev> <95888.rc476291750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95888#discussion_r477479347
X-GitHub-Login: danieldk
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

> Well, the `--with-python` with `pythonEnv` seems to work, as ch-grow does not complain anymore about missing libraries.

Because you are running in an environment where all the dependencies are available (e.g. a normal user/system profile). It does not work when they are not:

```
$ wrapit --ro-bind /sys /sys --share-net --bind $PWD $PWD `realpath results/charliecloud/bin/ch-builder2tar` hello $PWD/foo
/nix/store/xgn17nidg6lidr2880rlgshjfx1mnbwd-charliecloud-0.18/bin/ch-builder2tar: line 3: dirname: command not found
/nix/store/xgn17nidg6lidr2880rlgshjfx1mnbwd-charliecloud-0.18/bin/ch-builder2tar: line 4: /home/daniel/.cache/nixpkgs-review/pr-95888-1/../lib/charliecloud/base.sh: No such file or directory
```

(`wrapit` calls bubblewrap with some useful binds like `/nix`)

This is why either the files have to be patched to have the full paths to the dependencies or the scripts need to be wrapped to have `coreutils`, `docker`, etc in their `PATH`s.
