From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ida-free: init at 8.2
Date: Mon, 13 Feb 2023 16:08:23 +0000
Message-ID: <216145.rc1104691102@nixpkgs.nixlore.dev>
In-Reply-To: <216145.rc1104545155@nixpkgs.nixlore.dev>
References: <216145@nixpkgs.nixlore.dev> <216145.rc1104545155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216145#discussion_r1104691102
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/ida-free/default.nix b/pkgs/development/tools/analysis/ida-free/default.nix
> @@ -0,0 +1,113 @@
> [...]
> +    icon = icon;
> +    comment = "Freeware version of the world's smartest and most feature-full disassembler";
> +    desktopName = "IDA Free";
> +    genericName = "Interactive Disassembler";
> +    categories = [ "Development" ];
> +  };
> +
> +  ldLibraryPath = lib.makeLibraryPath [

its missing in ida

```
$ grep -r libunwind-x86_64.so.8 result/
grep: result/opt/ida-free/ida.hlp: binary file matches
grep: result/opt/ida-free/plugins/linux_user64.so: binary file matches
```

maybe use `autoPatchelfHook` to patch all the files
