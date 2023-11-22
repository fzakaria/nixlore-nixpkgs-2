From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xeus-cling: init at 0.15.3
Date: Wed, 22 Nov 2023 00:06:53 +0000
Message-ID: <244777.rc1401351376@nixpkgs.nixlore.dev>
In-Reply-To: <244777.rc1397981458@nixpkgs.nixlore.dev>
References: <244777@nixpkgs.nixlore.dev> <244777.rc1397981458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244777#discussion_r1401351376
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -17579,6 +17579,10 @@ with pkgs;
>      jre = jre8;
>    };
>  
> +  inherit (callPackage ../applications/editors/jupyter-kernels/xeus-cling { })
> +    cpp11-kernel cpp14-kernel cpp17-kernel cpp2a-kernel;
> +  xeus-cling = callPackage ../applications/editors/jupyter-kernels/xeus-cling/xeus-cling.nix { };

Yeah, I did argue just now against exposing kernels at the top-level :)

It's definitely on my roadmap. I could either do it in this PR or a subsequent one. Maybe a subsequent one would be cleaner? But I'm up for whatever you prefer.
