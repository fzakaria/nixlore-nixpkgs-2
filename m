From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go-task: init at 2.8.1
Date: Sat, 25 Jul 2020 06:18:56 +0000
Message-ID: <93619.rc460371629@nixpkgs.nixlore.dev>
In-Reply-To: <93619.patch.669155b09da1@nixpkgs.nixlore.dev>
References: <93619@nixpkgs.nixlore.dev> <93619.patch.669155b09da1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93619#discussion_r460371629
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/go-task/default.nix b/pkgs/development/tools/go-task/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +      --replace 'version = "master"' 'version = "${version}"'
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    homepage    = "https://taskfile.dev/";
> +    description = "A task runner / simpler Make alternative written in Go";
> +    license     = licenses.mit;
> +    platforms   = [ "x86_64-linux" ];

```suggestion
    platforms   = platforms.all;
```

Most Go programs are multiplatform. Any reason to restrict to x86_64 Linux? Try `platforms.all` and see if see builds it on AArch64 and Darwin.
