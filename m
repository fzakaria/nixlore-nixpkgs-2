From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ssh-key-confirmer: init at 0.1
Date: Mon, 27 Sep 2021 17:06:40 +0000
Message-ID: <139228.rc716884840@nixpkgs.nixlore.dev>
In-Reply-To: <139228.patch.c48c82533b47@nixpkgs.nixlore.dev>
References: <139228@nixpkgs.nixlore.dev> <139228.patch.c48c82533b47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139228#discussion_r716884840
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/ssh-key-confirmer/default.nix b/pkgs/tools/networking/ssh-key-confirmer/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "benjojo";
> +    repo = "ssh-key-confirmer";
> +    rev = "v${version}";
> +    sha256 = "18whj9ds3rpjj5b71lbadi37ps99v13nnmkn3vq28x6cqfdy6w09";
> +  };
> +
> +  vendorSha256 = "0v9yw6v8fj6dqgbkks4pnmvxx9b7jqdy7bn7ywddk396sbsxjiqa";

upstream makefile includes these ldflags
https://github.com/benjojo/ssh-key-confirmer/blob/v0.1/Makefile#L11
```suggestion
  vendorSha256 = "0v9yw6v8fj6dqgbkks4pnmvxx9b7jqdy7bn7ywddk396sbsxjiqa";
  
  ldflags = [ "-s" "-w" ];
```
