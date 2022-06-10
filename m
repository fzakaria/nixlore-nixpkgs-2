From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinystatus: init at unstable-2021-07-09
Date: Fri, 10 Jun 2022 16:05:48 +0000
Message-ID: <172373.rc894686738@nixpkgs.nixlore.dev>
In-Reply-To: <172373.patch.294742618e53@nixpkgs.nixlore.dev>
References: <172373@nixpkgs.nixlore.dev> <172373.patch.294742618e53@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172373#discussion_r894686738
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/tinystatus/default.nix b/pkgs/tools/networking/tinystatus/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    owner = "bderenzo";
> +    repo = "tinystatus";
> +    rev = "fc128adf240261ac99ea3e3be8d65a92eda52a73";
> +    sha256 = "sha256-FvQwibm6F10l9/U3RnNTGu+C2JjHOwbv62VxXAfI7/s=";
> +  };
> +  installPhase = ''
> +    runHook preInstall
> +    install -Dm755 tinystatus $out/bin/tinystatus

Why 755? 555.

```
ckie@cookiemonster ~ -> stat /nix/store/hkgpl034l6c5zgzhks2dyp7p41z6qyc4-hello-2.12/bin/hello
  File: /nix/store/hkgpl034l6c5zgzhks2dyp7p41z6qyc4-hello-2.12/bin/hello
  Size: 55656       Blocks: 112        IO Block: 4096   regular file
Device: 0,31    Inode: 67044974    Links: 2
Access: (0555/-r-xr-xr-x)  Uid: (    0/    root)   Gid: (    0/    root)
Access: 2022-06-10 19:05:22.584223024 +0300
Modify: 1970-01-01 02:00:01.000000000 +0200
Change: 2022-06-10 19:05:22.584223024 +0300
 Birth: 2022-06-10 19:05:22.557222892 +0300
```
