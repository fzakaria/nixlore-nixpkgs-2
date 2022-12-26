From: "urandom2" <urandom2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] karmor: init at 0.11.1
Date: Mon, 26 Dec 2022 22:05:37 +0000
Message-ID: <207794.rc1057352716@nixpkgs.nixlore.dev>
In-Reply-To: <207794.rc1057344067@nixpkgs.nixlore.dev>
References: <207794@nixpkgs.nixlore.dev> <207794.rc1057344067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207794#discussion_r1057352716
X-GitHub-Login: urandom2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/karmor/default.nix b/pkgs/applications/networking/cluster/karmor/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  nativeBuildInputs = [installShellFiles];
> +
> +  # integration tests require network access
> +  doCheck = false;
> +
> +  postInstall = ''
> +    mv $out/bin/{${src.repo},${pname}}

this is the binary name that they [use upstream](https://github.com/kubearmor/kubearmor-client/blob/main/Makefile#L16), so leaving `kubearmor-client` will likely only confuse consumers; also, my use of `${pname}` here is to prevent typos and dyslexia from creating subtle bugs. feel free to suggest changes, I will happily accept them, but I do not trust myself type the same string correctly every time.
