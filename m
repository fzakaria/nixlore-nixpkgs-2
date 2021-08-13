From: "efim" <efim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] wireguard maintenance (Summer of Nix issue 63)
Date: Fri, 13 Aug 2021 12:54:25 +0000
Message-ID: <133763.rc688491008@nixpkgs.nixlore.dev>
In-Reply-To: <133763.patch.79eee19bd06b@nixpkgs.nixlore.dev>
References: <133763@nixpkgs.nixlore.dev> <133763.patch.79eee19bd06b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133763#discussion_r688491008
X-GitHub-Login: efim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/wireguard-go/deps.nix b/pkgs/tools/networking/wireguard-go/deps.nix
> @@ -43,6 +57,1748 @@
>        url = "https://go.googlesource.com/tools";
>        rev = "90fa682c2a6e";
>        sha256 = "03ic2xsy51jw9749wl7gszdbz99iijbd2bckgygl6cm9w5m364ak";
> +      moduleDir = "";
> +    };
> +  }
> +    {
> +    goPackagePath = "bazil.org/fuse";



After version update source didn't compile due to missing packages
errors like
```
go/src/golang.zx2c4.com/wireguard/tun/netstack/tun.go:24:2: cannot find package "gvisor.dev/gvisor/pkg/tcpip" in any of:

        /nix/store/sppqwgfpqhjl1lk90gxfdyx2jqxbbfwk-go-1.16.7/share/go/src/gvisor.dev/gvisor/pkg/tcpip (from $GOROOT)
        /build/go/src/gvisor.dev/gvisor/pkg/tcpip (from $GOPATH)
```
Inspecting $src I found that there is additional dependencies file : $src/tun/netstack/go.mod
I've executed "vgo2nix" in the $src/tun/netstack dir and added content of generated deps.nix into root deps.nix

Is that common for project to have separate levels declaring different dependencies?
Would the correct way to solve this problem is to offer modification to "vgo2nix" that would check project filestricture recursively, searching for other do.mod files?
