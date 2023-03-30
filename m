From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] trash-cli: add shell completions
Date: Thu, 30 Mar 2023 15:08:51 +0000
Message-ID: <223887.rc1153411097@nixpkgs.nixlore.dev>
In-Reply-To: <223887.patch.ef52f6761a31@nixpkgs.nixlore.dev>
References: <223887@nixpkgs.nixlore.dev> <223887.patch.ef52f6761a31@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223887#discussion_r1153411097
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/trash-cli/default.nix b/pkgs/tools/misc/trash-cli/default.nix
> @@ -43,6 +43,16 @@ python3Packages.buildPythonApplication rec {
>  
>      runHook postInstallCheck
>    '';
> +  postInstall = ''
> +    for bin in trash{,-{empty,list,put,restore}}; do
> +      $out/bin/$bin --print-completion bash > $bin

There is a ready made tool to do this

https://github.com/caarlos0/nixpkgs/blob/28c08a222e13bf9533e3f92fb54af08c1658a509/pkgs/tools/package-management/nfpm/default.nix#L31
