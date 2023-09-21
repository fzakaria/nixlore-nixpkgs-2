From: "zeuner" <zeuner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tensorflow: 2.11.1 -> 2.13.0
Date: Thu, 21 Sep 2023 13:23:03 +0000
Message-ID: <255998.rc1333050770@nixpkgs.nixlore.dev>
In-Reply-To: <255998.rc1332743188@nixpkgs.nixlore.dev>
References: <255998@nixpkgs.nixlore.dev> <255998.rc1332743188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255998#discussion_r1333050770
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tensorflow/default.nix b/pkgs/development/python-modules/tensorflow/default.nix
> @@ -448,10 +483,7 @@ let
>        license = licenses.asl20;
>        maintainers = with maintainers; [ abbradar ];
>        platforms = with platforms; linux ++ darwin;
> -      # More vulnerabilities in 2.11.1 really; https://github.com/tensorflow/tensorflow/releases
> -      knownVulnerabilities = [ "CVE-2023-33976" ];
> -      broken = true || # most likely needs dealing with protobuf/abseil updates
> -        !(xlaSupport -> cudaSupport) || python.pythonVersion == "3.11";
> +      broken = !(xlaSupport -> cudaSupport) || python.pythonVersion == "3.11";

Yes, upstream has enabled it, although I'm not sure about the status. I applied your corresponding changes from https://github.com/NixOS/nixpkgs/commit/0ee6d5912941dc5648759910e545516e3fb59121.
