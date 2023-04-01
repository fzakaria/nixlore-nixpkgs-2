From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] trash-cli: add shell completions
Date: Sat, 01 Apr 2023 11:40:40 +0000
Message-ID: <223887.rc1155099136@nixpkgs.nixlore.dev>
In-Reply-To: <223887.rc1153411097@nixpkgs.nixlore.dev>
References: <223887@nixpkgs.nixlore.dev> <223887.rc1153411097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223887#discussion_r1155099136
X-GitHub-Login: bjornfor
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

Can we iterate over all files in /bin instead of listing them manually?
