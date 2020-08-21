From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pytorch-lightning: init at 0.8.5
Date: Fri, 21 Aug 2020 14:00:47 +0000
Message-ID: <95827.rc474716770@nixpkgs.nixlore.dev>
In-Reply-To: <95827.patch.fa712c971092@nixpkgs.nixlore.dev>
References: <95827@nixpkgs.nixlore.dev> <95827.patch.fa712c971092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95827#discussion_r474716770
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytorch-lightning/default.nix b/pkgs/development/python-modules/pytorch-lightning/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    repo = pname;
> +    rev = "${version}";
> +    sha256 = "12zhq4pnfcwbgcx7cs99c751gp3w0ysaf5ykv2lv8f4i360w3r5a";
> +  };
> +
> +  propagatedBuildInputs = [ pytorch tensorflow-tensorboard future pyyaml tqdm ];
> +
> +  checkInputs = [ pytest pytestCheckHook ];

```suggestion
  checkInputs = [ pytestCheckHook ];
```
Also not particularly needed since ``doCheck = false;``
