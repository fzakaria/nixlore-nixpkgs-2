From: "Freed-Wu" <Freed-Wu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] trash-cli: add shell completions
Date: Mon, 03 Apr 2023 16:26:47 +0000
Message-ID: <223887.rc1156189568@nixpkgs.nixlore.dev>
In-Reply-To: <223887.rc1153411097@nixpkgs.nixlore.dev>
References: <223887@nixpkgs.nixlore.dev> <223887.rc1153411097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223887#discussion_r1156189568
X-GitHub-Login: Freed-Wu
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

> I'm not sure how it works for you without adding a shtab build input but I needed it.

`shtab` is only used in build stage to generate shell completion scripts, and remove it will not effect `trash-cli` work normally. So is there any special reason to need it?
