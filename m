From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] foundationdb: add branch 6.2
Date: Sat, 09 Apr 2022 15:55:38 +0000
Message-ID: <97683.rc846651117@nixpkgs.nixlore.dev>
In-Reply-To: <97683.patch.25a0138dede3@nixpkgs.nixlore.dev>
References: <97683@nixpkgs.nixlore.dev> <97683.patch.25a0138dede3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97683#discussion_r846651117
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/foundationdb/cmake62.nix b/pkgs/servers/foundationdb/cmake62.nix
> @@ -0,0 +1,130 @@
> [...]
> +        inherit patches;
> +
> +        # fix up the use of the very weird and custom 'fdb_install' command by just
> +        # replacing it with cmake's ordinary version.
> +        postPatch = ''
> +        for x in bindings/c/CMakeLists.txt fdbserver/CMakeLists.txt fdbmonitor/CMakeLists.txt fdbbackup/CMakeLists.txt fdbcli/CMakeLists.txt; do
> +            substituteInPlace $x --replace 'fdb_install' 'install'
> +        done

```suggestion
          for x in bindings/c/CMakeLists.txt fdbserver/CMakeLists.txt fdbmonitor/CMakeLists.txt fdbbackup/CMakeLists.txt fdbcli/CMakeLists.txt; do
            substituteInPlace $x --replace 'fdb_install' 'install'
          done
```
