From: "rvolosatovs" <rvolosatovs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepspeech: init at 0.9.3
Date: Wed, 24 Mar 2021 17:47:12 +0000
Message-ID: <117416.rc600720470@nixpkgs.nixlore.dev>
In-Reply-To: <117416.rc600686072@nixpkgs.nixlore.dev>
References: <117416@nixpkgs.nixlore.dev> <117416.rc600686072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117416#discussion_r600720470
X-GitHub-Login: rvolosatovs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/deepspeech/default.nix b/pkgs/misc/deepspeech/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  name = "deepspeech-${version}";
> +  version = "0.9.3";
> +
> +  src = fetchurl {
> +    url = "https://github.com/mozilla/DeepSpeech/releases/download/v${version}/native_client.amd64.cpu.linux.tar.xz";
> +    sha256 = "1qy2gspprcxi76jk06ljp028xl0wkk1m3mqaxyf5qbhhfbvvpfap";
> +  };
> +  setSourceRoot = "sourceRoot=`pwd`";

Indeed, but it is - otherwise the archive does not get unpacked, I took this from another package in `nixpkgs`
https://github.com/NixOS/nixpkgs/blob/58b1c47c7714fd43abc12d194ebe0f6f4407a549/pkgs/tools/misc/ent/default.nix#L11-L13
