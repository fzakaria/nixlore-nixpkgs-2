From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opentelemetry-collector: init at 0.26.0
Date: Sun, 16 May 2021 23:30:41 +0000
Message-ID: <123232.rc633154501@nixpkgs.nixlore.dev>
In-Reply-To: <123232.rc633150681@nixpkgs.nixlore.dev>
References: <123232@nixpkgs.nixlore.dev> <123232.rc633150681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123232#discussion_r633154501
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/opentelemetry-collector/default.nix b/pkgs/tools/misc/opentelemetry-collector/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    repo = "${pname}-contrib";
> +    rev = "v${version}";
> +    sha256 = "03713b4bkhcz61maz0r5mkd36kv3rq8rji3qcpi9zf5bkkjs1yzb";
> +  };
> +
> +  vendorSha256 = if stdenv.isDarwin
> +    then "0anw3l6pq8yys2g2607ndhklb9m1i9krgjrw4wb99igavjzp3wpj"
> +    else "04h463d2d7g6wqp5mzkqlszwzdbq0pix6j7n2s9s80lwg7nh8k3h";

They are different though, I'm not sure why. Maybe a lot of the other `buildGoModule` don't support darwin so it didn't come up before.
