From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] charliecloud: 0.12 -> 0.18
Date: Tue, 25 Aug 2020 09:00:04 +0000
Message-ID: <95888.rc476291750@nixpkgs.nixlore.dev>
In-Reply-To: <95888.patch.1601ff7dd494@nixpkgs.nixlore.dev>
References: <95888@nixpkgs.nixlore.dev> <95888.patch.1601ff7dd494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95888#discussion_r476291750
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

This should use `python3.withPackages`. E.g. (untested):

```suggestion
  propagatedBuildInputs = [
    docker
    (python3.withPackages (ps: [ ps.lark-parser ps.requests ]))
  ];
```

Also, if I understand correctly, Python and Docker are runtime dependencies of charliecloud. If so, these should not be in `propagatedBuildInputs` since these dependencies are only available in build environments (e.g. `nix-build` or `nix-shell`). You have roughly three options (more or less in order of preference):

1. Put them in `buildInputs`. The configure script picks them up and the Python/Docker binary paths get embedded in the charliecloud binary.
2. Put them in `buildInputs`. They are not picked up, so you have to patch the code where Python/Docker are invoked to use their full paths.
3. Wrap the binary, adding Python/Docker to `PATH`.
