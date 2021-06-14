From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] mjolnir: init at 1.1.20, nixos/mjolnir: init, nixos/pantalaimon: init
Date: Mon, 14 Jun 2021 15:14:15 +0000
Message-ID: <123896.rc651040706@nixpkgs.nixlore.dev>
In-Reply-To: <123896.patch.87ef832e49f9@nixpkgs.nixlore.dev>
References: <123896@nixpkgs.nixlore.dev> <123896.patch.87ef832e49f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123896#discussion_r651040706
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/mjolnir.nix b/nixos/modules/services/matrix/mjolnir.nix
> @@ -0,0 +1,239 @@
> [...]
> +    let
> +      yqEvalStr = concatImapStringsSep " * " (pos: _: "select(fileIndex == ${toString (pos - 1)})") configFiles;
> +      yqEvalArgs = concatStringsSep " " configFiles;
> +    in
> +    ''
> +      # mjolnir will try to load a config from "./config/default.yaml" in the working directory
> +      # -> let's place the generated config there
> +      mkdir -p ${cfg.dataPath}/config

It looks like the mjolnir config is created with some somewhat generous permissions:

```
[root@kif:~]# stat /var/lib/mjolnir/config/default.yaml
  File: /var/lib/mjolnir/config/default.yaml
  Size: 6550      	Blocks: 10         IO Block: 6656   regular file
Device: 1bh/27d	Inode: 49088       Links: 1
Access: (0644/-rw-r--r--)  Uid: (  990/ mjolnir)   Gid: (  989/ mjolnir)
Access: 2021-06-14 15:07:38.557290877 +0000
Modify: 2021-06-14 15:12:39.376004070 +0000
Change: 2021-06-14 15:12:39.376004070 +0000
 Birth: -

```

however an unprivileged user can't access it due to the parent directory:

```
[root@kif:~]# stat /var/lib/mjolnir/
  File: /var/lib/mjolnir/
  Size: 4         	Blocks: 1          IO Block: 131072 directory
Device: 1bh/27d	Inode: 264677      Links: 3
Access: (0700/drwx------)  Uid: (  990/ mjolnir)   Gid: (  989/ mjolnir)
Access: 2021-06-14 15:07:38.538291044 +0000
Modify: 2021-06-14 15:12:02.775251291 +0000
Change: 2021-06-14 15:12:02.775251291 +0000
 Birth: -
```

but I wonder if we should drop the umask anyway.
