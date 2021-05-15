From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reproxy: init at 0.5.1
Date: Sat, 15 May 2021 16:46:33 +0000
Message-ID: <123037.rc632981275@nixpkgs.nixlore.dev>
In-Reply-To: <123037.patch.536b5f81655e@nixpkgs.nixlore.dev>
References: <123037@nixpkgs.nixlore.dev> <123037.patch.536b5f81655e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123037#discussion_r632981275
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/reproxy/default.nix b/pkgs/servers/reproxy/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +      --replace "Test_Main" "Skip_Main"
> +  '';
> +
> +  vendorSha256 = null;
> +
> +  postInstall = ''
> +    mv $out/bin/{app,reproxy}
> +  '';

According to the [`Makefile`](https://github.com/umputun/reproxy/blob/master/Makefile#L21) it looks like that by using `buildFlagsArray` the output could be defined. Thus, not renaming needed.

With `main.revision=$(version)` in the `buildFlagsArray` probably the version could show up in the output.

```bash
ew/pr-123037/results/reproxy/bin]$ ./reproxy -h
reproxy unknown
[...]
```
