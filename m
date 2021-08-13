From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtsp-simple-server: 0.15.4 -> 0.17.1
Date: Fri, 13 Aug 2021 21:08:53 +0000
Message-ID: <133690.rc688781912@nixpkgs.nixlore.dev>
In-Reply-To: <133690.patch.8c64f5f057bb@nixpkgs.nixlore.dev>
References: <133690@nixpkgs.nixlore.dev> <133690.patch.8c64f5f057bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133690#discussion_r688781912
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/rtsp-simple-server/default.nix b/pkgs/servers/rtsp-simple-server/default.nix
> @@ -5,22 +5,22 @@
> [...]
> +  vendorSha256 = "sha256-buQW5jMnHyHc/oYdmfTnoktFRG3V3SNxn7t5mAwmiJI=";
>  
>    # Tests need docker
>    doCheck = false;
>  
>    buildFlagsArray = [
> -    "-ldflags=-X main.Version=${version}"
> +    "-ldflags=-X github.com/aler9/rtsp-simple-server/internal/core.version=v${version}"

```suggestion
    # In the future, we might need to switch to `main.Version`, considering:
    # https://github.com/aler9/rtsp-simple-server/issues/503 
    "-ldflags=-X github.com/aler9/rtsp-simple-server/internal/core.version=v${version}"
```
