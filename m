From: "Freed-Wu" <Freed-Wu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] trash-cli: add shell completions
Date: Mon, 03 Apr 2023 19:50:04 +0000
Message-ID: <223887.rc1156393979@nixpkgs.nixlore.dev>
In-Reply-To: <223887.rc1153411097@nixpkgs.nixlore.dev>
References: <223887@nixpkgs.nixlore.dev> <223887.rc1153411097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223887#discussion_r1156393979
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

However, Archlinux's trash-cli uses shtab as a make depend: <https://archlinux.org/packages/community/any/trash-cli/> I feel like imitating other package managers may be better?
