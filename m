From: "vs49688" <vs49688@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protoc-gen-go-vtproto: init at 0.2.0
Date: Mon, 22 Nov 2021 15:57:20 +0000
Message-ID: <144449.rc754415146@nixpkgs.nixlore.dev>
In-Reply-To: <144449.rc754394238@nixpkgs.nixlore.dev>
References: <144449@nixpkgs.nixlore.dev> <144449.rc754394238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144449#discussion_r754415146
X-GitHub-Login: vs49688
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/protoc-gen-go-vtproto/default.nix b/pkgs/development/tools/protoc-gen-go-vtproto/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    repo = "vtprotobuf";
> +    rev = "v${version}";
> +    sha256 = "0kjjpfsiws4vi36ha1gajb97rwcggqw753mv2jqf09kdfszz9p63";
> +  };
> +
> +  vendorSha256 = "01lxwlgh3y3gp22gk5qx7r60c1j63pnpi6jnri8gf2lmiiib8fdc";
> +
> +  # conformance_test.go:55: execution error: fork/exec conformance/conformance-test-runner: no such file or directory

No, it's trying to run the `conformance-test-runner` from the protobuf source tree. This test isn't normally run unless you're developing vtproto itself. I can turn it off with `excludedPackages = "\\conformance";`, if that's better?
