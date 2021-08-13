From: "andrew-d" <andrew-d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtsp-simple-server: 0.15.4 -> 0.17.1
Date: Fri, 13 Aug 2021 16:02:36 +0000
Message-ID: <133690.rc688622796@nixpkgs.nixlore.dev>
In-Reply-To: <133690.rc688266192@nixpkgs.nixlore.dev>
References: <133690@nixpkgs.nixlore.dev> <133690.rc688266192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133690#discussion_r688622796
X-GitHub-Login: andrew-d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/rtsp-simple-server/default.nix b/pkgs/servers/rtsp-simple-server/default.nix
> @@ -5,22 +5,22 @@
> [...]
> -  vendorSha256 = "sha256-T5LWbxYsKnG5eaYLR/rms6+2DXv2lV9o39BvF7HapZY=";
> +  vendorSha256 = "sha256-buQW5jMnHyHc/oYdmfTnoktFRG3V3SNxn7t5mAwmiJI=";
>  
>    # Tests need docker
>    doCheck = false;
>  
>    buildFlagsArray = [
> -    "-ldflags=-X main.Version=${version}"

Yep! This looks like a bug upstream, actually - I'll be filing an issue at some point. You can see in the `main.go` file that there's no `version` variable:
https://github.com/aler9/rtsp-simple-server/blob/v0.17.1/main.go

And that there is one in `internal/core`:
https://github.com/aler9/rtsp-simple-server/blob/v0.17.1/internal/core/core.go#L18

Which is used here:
https://github.com/aler9/rtsp-simple-server/blob/v0.17.1/internal/core/core.go#L56-L59
