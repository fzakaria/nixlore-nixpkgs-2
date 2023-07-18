From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages: multiple outputs for redistributables
Date: Tue, 18 Jul 2023 21:00:45 +0000
Message-ID: <240498.rc1267301740@nixpkgs.nixlore.dev>
In-Reply-To: <240498.rc1266039950@nixpkgs.nixlore.dev>
References: <240498@nixpkgs.nixlore.dev> <240498.rc1266039950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240498#discussion_r1267301740
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/cudatoolkit/redist/find_outputs/find_outputs/outputs.py b/pkgs/development/compilers/cudatoolkit/redist/find_outputs/find_outputs/outputs.py
> @@ -0,0 +1,311 @@
> [...]
> +class ReleaseFeatures(BaseModel):
> +    root_dirs: Sequence[str] = Field(alias="rootDirs")
> +    has_bin: bool = Field(False, alias="hasBin")
> +    has_dev: bool = Field(False, alias="hasDev")
> +    has_doc: bool = Field(False, alias="hasDoc")
> +    has_lib: bool = Field(False, alias="hasLib")
> +    has_static: bool = Field(False, alias="hasStatic")
> +    has_sample: bool = Field(False, alias="hasSample")

Nixpkgs seems to use camel case for non-package related attributes, so I wanted to make sure that when writing the JSON file out that I use a naming scheme consistent with what Nixpkgs already has.

With aliases, I can tell Pydantic to export the fields under their alias and avoid the need to special-case them and fix the field names while I'm exporting to JSON.

Does that make sense?

Elsewhere I use aliases to read in data which does not follow Python's naming conventions (hyphens in field names, mostly).
