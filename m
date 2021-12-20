From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildkit-nix: init at 0.0.1
Date: Mon, 20 Dec 2021 11:53:25 +0000
Message-ID: <151407.rc772303764@nixpkgs.nixlore.dev>
In-Reply-To: <151407.patch.58b4f1abe0d7@nixpkgs.nixlore.dev>
References: <151407@nixpkgs.nixlore.dev> <151407.patch.58b4f1abe0d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151407#discussion_r772303764
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/buildkit-nix/default.nix b/pkgs/applications/virtualization/buildkit-nix/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "sha256-Bdw7kYAZmRf1VOJ8y7JISQbAo0vLjWlo0j5x+VD9lSU=";
> +  };
> +
> +  vendorSha256 = "sha256-c+VHt2uTaEQIXsmJ9TA7X5lfMxGL9yKbbnnXn4drCLU=";
> +
> +  meta = with lib; {

[Same as the upstream build.](https://github.com/AkihiroSuda/buildkit-nix/blob/8f34874e94858da7e6673332caafd950bb0e4827/bootstrap.Dockerfile#L8-L9)

```suggestion
  vendorSha256 = "sha256-c+VHt2uTaEQIXsmJ9TA7X5lfMxGL9yKbbnnXn4drCLU=";
  
  CGO_ENABLED = 0;
  
  ldflags = [ "-s" "-w" ];

  meta = with lib; {
```
