From: "proofconstruction" <proofconstruction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] ttfsample: init at 0.3.0
Date: Mon, 11 Sep 2023 14:46:42 +0000
Message-ID: <234661.rc1321669302@nixpkgs.nixlore.dev>
In-Reply-To: <234661.patch.d8e820603893@nixpkgs.nixlore.dev>
References: <234661@nixpkgs.nixlore.dev> <234661.patch.d8e820603893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234661#discussion_r1321669302
X-GitHub-Login: proofconstruction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ttfsample/default.nix b/pkgs/tools/misc/ttfsample/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +        meta = with lib; {
> +                description = "Create images of fonts";
> +                homepage = "https://github.com/StefanSchroeder/ttfsample";
> +                license = licenses.mit;
> +                maintainers = with maintainers; [ stefanschroeder ];
> +                mainProgram = "ttfsample";
> +        };
> +}

```suggestion
buildGoModule rec {
  pname = "ttfsample";
  version = "0.3.0";

  src = fetchFromGitHub {
    owner = "StefanSchroeder";
    repo = "ttfsample";
    rev = "${version}";
    hash = "sha256-qB6n0xaBvjmBOOId4SLjc5Oi59DbtvLdSUw98AZcn0o=";
  };

  vendorSha256 = "sha256-7kse3MYIj3Q0WL/fgR6TFmMGNQUSKuJM7+IqB83rwFY=";

  meta = with lib; {
    description = "Create images of fonts";
    homepage = "https://github.com/StefanSchroeder/ttfsample";
    license = licenses.mit;
    maintainers = with maintainers; [ stefanschroeder ];
    mainProgram = "ttfsample";
  };
}
```

Fixed whitespace
