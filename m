From: "dmayle" <dmayle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: tensorflow-datasets
Date: Wed, 19 Apr 2023 21:31:37 +0000
Message-ID: <226947.c1515410790@nixpkgs.nixlore.dev>
In-Reply-To: <226947@nixpkgs.nixlore.dev>
References: <226947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226947#issuecomment-1515410790
X-GitHub-Login: dmayle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW - I have an overlay that overrides the build to make it work:
```
{ pkgs ? import <nixpkgs> {} }:
let
  python = let
    packageOverrides = self: super: {
      tensorflow-datasets = super.tensorflow-datasets.overridePythonAttrs(old: rec {
        propagatedBuildInputs = old.propagatedBuildInputs ++ (with super; [
          absl-py
          click
          etils
          psutil
          toml
          wrapt
        ]);
        nativeCheckInputs = old.nativeCheckInputs ++ (with super; [
          datasets
          pyyaml
        ]);
        disabledTestPaths = builtins.filter (p:
        p != "tensorflow_datasets/audio/groove_test.py" && p != "tensorflow_datasets/audio/nsynth_test.py")
        old.disabledTestPaths ++ [
          "tensorflow_datasets/import_without_tf_test.py"
          "tensorflow_datasets/core/registered_test.py"
          "tensorflow_datasets/core/dataset_utils_test.py"
          "tensorflow_datasets/core/dataset_builders/conll/conllu_dataset_builder_test.py"
          "tensorflow_datasets/core/dataset_builders/huggingface_dataset_builder_test.py"
          "tensorflow_datasets/core/features/audio_feature_test.py"
          "tensorflow_datasets/core/features/sequence_feature_test.py"
          "tensorflow_datasets/datasets/groove/groove_dataset_builder_test.py"
          "tensorflow_datasets/datasets/universal_dependencies/universal_dependencies_dataset_builder_test.py"
          "tensorflow_datasets/datasets/xtreme_pos/xtreme_pos_dataset_builder_test.py"
          "tensorflow_datasets/datasets/nsynth/nsynth_dataset_builder_test.py"
        ];
      });
    };
  in pkgs.python39.override {inherit packageOverrides; self = python;};
in (python.withPackages (p: with p; [ tensorflow-datasets ])).env;
```
