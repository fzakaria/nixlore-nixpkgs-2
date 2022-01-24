From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nextflow: init at 21.10.6
Date: Mon, 24 Jan 2022 20:21:19 +0000
Message-ID: <152961.rc791121105@nixpkgs.nixlore.dev>
In-Reply-To: <152961.patch.1fb2d1e78404@nixpkgs.nixlore.dev>
References: <152961@nixpkgs.nixlore.dev> <152961.patch.1fb2d1e78404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152961#discussion_r791121105
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/nextflow/default.nix b/pkgs/development/interpreters/nextflow/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +  postFixup = ''
> +  wrapProgram $out/bin/${pname} --prefix PATH : ${lib.makeBinPath buildInputs}
> +  '';
> +
> +  meta = with lib; {
> +    description = "A DSL for data-driven computational pipelines";
> +    longDescription = "Nextflow is a bioinformatics workflow manager that enables the development of portable and reproducible workflows. It supports deploying workflows on a variety of execution platforms including local, HPC schedulers, AWS Batch, Google Cloud Life Sciences, and Kubernetes. Additionally, it provides support for manage your workflow dependencies through built-in support for Conda, Docker, Singularity, and Modules.";

```suggestion
    longDescription = ''
      Nextflow is a bioinformatics workflow manager that enables the development of portable and reproducible workflows. 
      It supports deploying workflows on a variety of execution platforms including local, HPC schedulers, AWS Batch, Google Cloud Life Sciences, and Kubernetes. 
      Additionally, it provides support for manage your workflow dependencies through built-in support for Conda, Docker, Singularity, and Modules. 
    '';
```
