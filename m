From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] efficient-compression-tool: init at 0.9.1
Date: Tue, 26 Apr 2022 11:37:03 +0000
Message-ID: <170014.rc858608290@nixpkgs.nixlore.dev>
In-Reply-To: <170014.rc858111800@nixpkgs.nixlore.dev>
References: <170014@nixpkgs.nixlore.dev> <170014.rc858111800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170014#discussion_r858608290
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/compression/efficient-compression-tool/default.nix b/pkgs/tools/compression/efficient-compression-tool/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  version = "0.8.3";
> +
> +  src = fetchFromGitHub {
> +    owner = "fhanau";
> +    repo = "Efficient-Compression-Tool";
> +    rev = "v${version}";
> +    sha256 = "sha256-IHqIKVUvis9LtxFAQz7ItBHZ+BxxWD1VKiNmlTV+UyI=";
> +    fetchSubmodules = true;

It basically disabled support for a lot of things and set those 3 values https://github.com/fhanau/Efficient-Compression-Tool/blob/master/src/pngusr.h#L92-L94

We could just overwrite our libpng. The libpng version used here is 3 years old.
