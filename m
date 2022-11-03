From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/50] updateGolangSysHook: init
Date: Thu, 03 Nov 2022 22:37:03 +0000
Message-ID: <199243.rc1013460403@nixpkgs.nixlore.dev>
In-Reply-To: <199243.rc1013452394@nixpkgs.nixlore.dev>
References: <199243@nixpkgs.nixlore.dev> <199243.rc1013452394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199243#discussion_r1013460403
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/update-golang-sys-hook.sh b/pkgs/build-support/setup-hooks/update-golang-sys-hook.sh
> @@ -0,0 +1,14 @@
> [...]
> +_updateGolangSys() {
> +    sed -i '/golang.org\/x\/sys/d' go.mod
> +    cat >>go.mod <<EOF
> +require (
> +    golang.org/x/sys v0.0.0-20220731174439-a90be440212d // indirect
> +)
> +EOF
> +    cat >>go.sum <<EOF

Indeed, there are packages on which the hook doesn't work, e.g. `podgrab`, with the error

```
golang.org/x/sys@v0.0.0-20220731174439-a90be440212d: is explicitly required in go.mod, but not marked as explicit in vendor/modules.txt
```

Otherwise, the hook already works pretty well on most failing packages on Hydra.
