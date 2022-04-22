From: "rhoriguchi" <rhoriguchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] gnomeExtensions: improve update script
Date: Fri, 22 Apr 2022 22:54:04 +0000
Message-ID: <168981.rc856621653@nixpkgs.nixlore.dev>
In-Reply-To: <168981.rc855522354@nixpkgs.nixlore.dev>
References: <168981@nixpkgs.nixlore.dev> <168981.rc855522354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168981#discussion_r856621653
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/update-extensions.py b/pkgs/desktops/gnome/extensions/update-extensions.py
> @@ -37,6 +36,10 @@
>  for shell_version in supported_versions.keys():
>      package_name_registry[shell_version] = {}
>  
> +dir_path = Path(__file__).resolve().parent
> +
> +nix_store_pattern = re.compile(r"/nix/store/[\w|\.|-]*")

Good find, I've added a `+` and `=`. I'm not fixing the `.drv` ones, since those are anyway no store paths created by `nix-prefetch-url`

```
python3 -c 'import re, glob; nix_store_pattern = re.compile(r"/nix/store/[\w|\.|=|+|-]*$"); print(list(filter(lambda p: not nix_store_pattern.match(p) and not ".drv" in p, glob.glob("/nix/store/*"))))'
```

---

Edit: This is obsolete with `--print-path`, since the store path is outputted in a new line.
