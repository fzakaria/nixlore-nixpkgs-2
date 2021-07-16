From: "tricktron" <tricktron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkvtoolnix: 56.0.0 -> 59.0.0
Date: Fri, 16 Jul 2021 13:38:12 +0000
Message-ID: <130248.rc671261434@nixpkgs.nixlore.dev>
In-Reply-To: <130248.patch.bf2f800d2ada@nixpkgs.nixlore.dev>
References: <130248@nixpkgs.nixlore.dev> <130248.patch.bf2f800d2ada@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130248#discussion_r671261434
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mkvtoolnix/default.nix b/pkgs/applications/video/mkvtoolnix/default.nix
> @@ -1,69 +1,138 @@
> [...]
>  
> +  buildPhase = phase "Build" "";
> +
> +  installPhase = phase "Install" "install";
> +
> +  doCheck = true;
> +
> +  checkPhase = phase "Check" "tests:run_unit";

Just out of curiosity: What is the benefit of your `phase` function over the following:
```suggestion
  buildPhase = "rake";

  installPhase = "rake install";

  doCheck = true;

  checkPhase = "rake tests:run_unit"
```
