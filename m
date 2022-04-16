From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] writeShellApplication: init
Date: Sat, 16 Apr 2022 13:38:47 +0000
Message-ID: <141400.rc851628852@nixpkgs.nixlore.dev>
In-Reply-To: <141400.rc851614379@nixpkgs.nixlore.dev>
References: <141400@nixpkgs.nixlore.dev> <141400.rc851614379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141400#discussion_r851628852
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders.nix b/pkgs/build-support/trivial-builders.nix
> @@ -249,6 +250,60 @@ rec {
> [...]
> +      destination = "/bin/${name}";
> +      text = ''
> +        #!${runtimeShell}
> +        set -o errexit
> +        set -o nounset
> +        set -o pipefail
> +
> +        export PATH="${lib.makeBinPath runtimeInputs}:$PATH"

@DavHau This doesn't address your question about appending here, but if you have an acute need: you're describing why resholve exists. Here's the informal nixpkgs doc for [`resholve.writeScript` and `resholve.writeScriptBin`](https://github.com/NixOS/nixpkgs/blob/163f66a804c6b682bb8655532589088cf43326fe/pkgs/development/misc/resholve/README.md#basic-resholvewritescript-and-resholvewritescriptbin-examples)
