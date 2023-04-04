From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] singularity-tools: refactor and add definition-based image buider
Date: Tue, 04 Apr 2023 11:52:36 +0000
Message-ID: <224636.rc1157132616@nixpkgs.nixlore.dev>
In-Reply-To: <224636.patch.53a10657ff83@nixpkgs.nixlore.dev>
References: <224636@nixpkgs.nixlore.dev> <224636.patch.53a10657ff83@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224636#discussion_r1157132616
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/singularity-tools/default.nix b/pkgs/build-support/singularity-tools/default.nix
> @@ -109,14 +82,280 @@ rec {
> [...]
> +  #   let
> +  #     projectName = singularity.projectName or "singularity";
> +  #     runAsRootFile = shellScript "run-as-root.sh" runAsRoot;
> +  #     runScriptFile = shellScript "run-script.sh" runScript;
> +  #     result = vmTools.runInLinuxVM (
> +  #       runCommand "${projectName}-image-${name}.sif"
> +  #         {
> +  #           buildInputs = [ singularity e2fsprogs util-linux gawk ];

What's the `gawk` in `buildInputs` for?
