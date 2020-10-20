From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] autoPatchelfHook: optimize performance; better error handling
Date: Tue, 20 Oct 2020 18:55:15 +0000
Message-ID: <101142.rc508765978@nixpkgs.nixlore.dev>
In-Reply-To: <101142.patch.05fa0f1a2ec5@nixpkgs.nixlore.dev>
References: <101142@nixpkgs.nixlore.dev> <101142.patch.05fa0f1a2ec5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101142#discussion_r508765978
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/auto-patchelf.sh b/pkgs/build-support/setup-hooks/auto-patchelf.sh
> @@ -1,9 +1,16 @@
> [...]
>  gatherLibraries() {
>      autoPatchelfLibs+=("$1/lib")
>  }
>  
> +# wrapper around patchelf to raise proper error messages
> +# containing the tried file name and command
> +runPatchelf() {
> +  patchelf $@ || (echo "Command failed: patchelf $@" && exit 1)

```suggestion
  patchelf "$@" || (echo "Command failed: patchelf $*" && exit 1)
```
(at least it's better according to shellcheck)
