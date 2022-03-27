From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocm: init at 0.1.62
Date: Sun, 27 Mar 2022 10:23:37 +0000
Message-ID: <165483.rc835884879@nixpkgs.nixlore.dev>
In-Reply-To: <165483.patch.d252b804df70@nixpkgs.nixlore.dev>
References: <165483@nixpkgs.nixlore.dev> <165483.patch.d252b804df70@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165483#discussion_r835884879
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/ocm/default.nix b/pkgs/applications/networking/cluster/ocm/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    sha256 = "0kv0zcx6wdlyid37ygzg05xyyk77ybd2qcdgbswjv6crcjh1xdrd";
> +  };
> +
> +  vendorSha256 = "sha256-nXUrbF9mcHy8G7c+ktQixBmmf6x066gpuaZ0eUsJQwc=";
> +
> +  # Tests expect the binary to be located in the root directory.
> +  preCheck = ''
> +    cp $GOPATH/bin/ocm ocm

```suggestion
    ln -s $GOPATH/bin/ocm ocm
```
