From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python310Packages.ffcv: fix build
Date: Mon, 25 Apr 2022 02:59:55 +0000
Message-ID: <170158.rc857228559@nixpkgs.nixlore.dev>
In-Reply-To: <170158.patch.9b2d864e1454@nixpkgs.nixlore.dev>
References: <170158@nixpkgs.nixlore.dev> <170158.patch.9b2d864e1454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170158#discussion_r857228559
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytorch-pfn-extras/default.nix b/pkgs/development/python-modules/pytorch-pfn-extras/default.nix
> @@ -19,16 +21,29 @@ buildPythonPackage rec {
> [...]
>  
> -  checkInputs = [ onnx pytestCheckHook ];
> +  checkInputs = [ onnx pytestCheckHook torchvision ];
> +
> +  preCheck = ''
> +    # ignore all pytest warnings
> +    rm pytest.ini
> +  '';

```suggestion
  # ignore all pytest warnings
  preCheck = ''
    rm pytest.ini
  '';
```

This way we don't cause a rebuild if someone ever wants to update the comment.
