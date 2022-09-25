From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker: re-allow overriding of docker components
Date: Sun, 25 Sep 2022 20:17:34 +0000
Message-ID: <192887.rc979452876@nixpkgs.nixlore.dev>
In-Reply-To: <192887.patch.8e7a3541a4ac@nixpkgs.nixlore.dev>
References: <192887@nixpkgs.nixlore.dev> <192887.patch.8e7a3541a4ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192887#discussion_r979452876
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/docker/default.nix b/pkgs/applications/virtualization/docker/default.nix
> @@ -144,6 +144,9 @@ rec {
>      pname = "docker";
>      inherit version;
>  
> +    # below inherits allow overriding of docker components
> +    inherit docker-runc docker-containerd docker-proxy docker-tini moby;

```suggestion
    inherit moby;
```
I can only see moby being used in this function. How are the other ones used?
