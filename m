From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tensorboardx: fix build after upgrade to PyTorch 1.6
Date: Tue, 10 Nov 2020 23:16:16 +0000
Message-ID: <97261.rc520934904@nixpkgs.nixlore.dev>
In-Reply-To: <97261.patch.0223525336ac@nixpkgs.nixlore.dev>
References: <97261@nixpkgs.nixlore.dev> <97261.patch.0223525336ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97261#discussion_r520934904
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tensorboardx/default.nix b/pkgs/development/python-modules/tensorboardx/default.nix
> @@ -19,6 +19,12 @@ buildPythonPackage rec {
>  
>    propagatedBuildInputs = [ numpy protobuf six ];
>  
> +  # apparently torch API changed a bit at 1.6
> +  postPatch = ''
> +    substituteInPlace tensorboardX/pytorch_graph.py --replace "torch.onnx.set_training(model, False)" "torch.onnx.select_model_mode_for_export(model, torch.onnx.TrainingMode.EVAL)"
> +  '';

for readability
```suggestion
  postPatch = ''
    substituteInPlace tensorboardX/pytorch_graph.py \
      --replace "torch.onnx.set_training(model, False)" \
                "torch.onnx.select_model_mode_for_export(model, torch.onnx.TrainingMode.EVAL)"
  '';
```
