From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_multiple-outputs.sh:_silence_'rmdir:_failed_to_?= =?utf-8?q?remove_..._Directory_n=E2=80=A6?=
Date: Fri, 03 Mar 2023 18:11:29 +0000
Message-ID: <219182.rc1124846279@nixpkgs.nixlore.dev>
In-Reply-To: <219182.rc1124840765@nixpkgs.nixlore.dev>
References: <219182@nixpkgs.nixlore.dev> <219182.rc1124840765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219182#discussion_r1124846279
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/multiple-outputs.sh b/pkgs/build-support/setup-hooks/multiple-outputs.sh
> @@ -138,7 +138,7 @@ moveToOutput() {
>  
>              # remove empty directories, printing iff at least one gets removed
>              local srcParent="$(readlink -m "$srcPath/..")"
> -            if rmdir "$srcParent"; then
> +            if rmdir "$srcParent" 2>/dev/null; then

Ah, it runs on usually-non-empty dirs. Please ignore.
