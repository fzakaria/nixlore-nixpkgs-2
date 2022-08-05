From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ddosify: 0.8.0 -> 0.8.1
Date: Fri, 05 Aug 2022 08:38:21 +0000
Message-ID: <182773.rc938586361@nixpkgs.nixlore.dev>
In-Reply-To: <182773.rc928466516@nixpkgs.nixlore.dev>
References: <182773@nixpkgs.nixlore.dev> <182773.rc928466516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182773#discussion_r938586361
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/ddosify/default.nix b/pkgs/development/tools/ddosify/default.nix
> @@ -2,20 +2,22 @@
> [...]
>  
>    vendorSha256 = "sha256-mq82KNa01gHvW+RUREra+ysaJ1YWIwX0v/uYMxmFN4M=";
>  
>    ldflags = [
>      "-s -w"
>      "-X main.GitVersion=${version}"
> +    "-X main.GitCommit=${version}"
> +    "-X main.BuildDate=1970-01-01T00:00:00"

So, little time to debug and not a good reason to leave this a stale, so I am doing the same as https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/networking/cluster/argocd-autopilot/default.nix#L25.
