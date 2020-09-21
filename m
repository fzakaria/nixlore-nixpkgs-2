From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] popeye: init at 0.8.10
Date: Mon, 21 Sep 2020 15:37:31 +0000
Message-ID: <98370.rc492158803@nixpkgs.nixlore.dev>
In-Reply-To: <98370.rc492065641@nixpkgs.nixlore.dev>
References: <98370@nixpkgs.nixlore.dev> <98370.rc492065641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98370#discussion_r492158803
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/popeye/default.nix b/pkgs/applications/networking/cluster/popeye/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  };
> +
> +  buildFlagsArray = ''
> +    -ldflags=
> +      -s -w
> +      -X github.com/derailed/popeye/cmd.version=${version}
> +      -X github.com/derailed/popeye/cmd.commit=b7a876eafd4f7ec5683808d8d6880c41c805056a
> +      -X github.com/derailed/popeye/cmd.date=2020-08-25T23:02:30Z

You can find the meaning of the flags here: https://golang.org/cmd/link/
But basically I use this to set the version of the package, otherwise `popeye version` will return nothing, the same is valid for `velero`.
The importpaths was extracted from here: https://github.com/derailed/popeye/blob/master/Makefile
