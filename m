From: "hexchen" <hexchen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker: re-allow overriding of docker components
Date: Sun, 25 Sep 2022 20:20:35 +0000
Message-ID: <192887.rc979453172@nixpkgs.nixlore.dev>
In-Reply-To: <192887.rc979452876@nixpkgs.nixlore.dev>
References: <192887@nixpkgs.nixlore.dev> <192887.rc979452876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192887#discussion_r979453172
X-GitHub-Login: hexchen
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

you're right, seems that i missed that; i'll change it to only inherit moby.
