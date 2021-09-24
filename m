From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kaldi: fix build
Date: Fri, 24 Sep 2021 10:26:00 +0000
Message-ID: <139299.rc715498044@nixpkgs.nixlore.dev>
In-Reply-To: <139299.patch.c1d266076501@nixpkgs.nixlore.dev>
References: <139299@nixpkgs.nixlore.dev> <139299.patch.c1d266076501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139299#discussion_r715498044
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/kaldi/default.nix b/pkgs/tools/audio/kaldi/default.nix
> @@ -54,6 +54,9 @@ stdenv.mkDerivation {
>        # fix up this call:
>        # https://github.com/kaldi-asr/kaldi/blob/c9d8b9ad3fef89237ba5517617d977b7d70a7ed5/cmake/VersionHelper.cmake#L8
>        echo 0
> +    elif [[ "$1" == "rev-parse" ]]; then
> +      echo 0bca6e76d24647427356dc242b0adbf3b5f1a8d9

```suggestion
      echo ${openfst.rev}
```
