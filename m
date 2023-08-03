From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wasmserve: init at 1.0.0
Date: Thu, 03 Aug 2023 16:42:11 +0000
Message-ID: <228659.rc1283461624@nixpkgs.nixlore.dev>
In-Reply-To: <228659.patch.7079aa85667b@nixpkgs.nixlore.dev>
References: <228659@nixpkgs.nixlore.dev> <228659.patch.7079aa85667b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228659#discussion_r1283461624
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/wasmserve/default.nix b/pkgs/development/tools/wasmserve/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +  vendorHash = null;
> +  meta = with lib; {
> +    description = "An HTTP server for testing Wasm";
> +    homepage = "https://github.com/hajimehoshi/wasmserve";
> +    license = licenses.asl20;
> +    maintainers = [ maintainers.kirillrdy ];
> +  };
> +}

```suggestion
{ lib
, buildGoModule
, fetchFromGitHub
}:

buildGoModule rec {
  pname = "wasmserve";
  version = "1.0.0";

  src = fetchFromGitHub {
    owner = "hajimehoshi";
    repo = "wasmserve";
    rev = "v${version}";
    hash = "sha256-KlCbUre6yIorE1ZM++Rto8vgwVGsC1wZj1xCd3AwQy0=";
  };

  vendorHash = null;

  meta = with lib; {
    description = "An HTTP server for testing Wasm";
    homepage = "https://github.com/hajimehoshi/wasmserve";
    license = licenses.asl20;
    maintainers = with maintainers; [ kirillrdy ];
  };
}
```

just some formatting nitpicks. 
btw do you know [nix-init](https://github.com/nix-community/nix-init)? would have probably work great for this.
