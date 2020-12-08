From: "rmcgibbo" <rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nice-dcv-client: init at 2020.2.1737-1
Date: Tue, 08 Dec 2020 14:57:10 +0000
Message-ID: <103939.rc538464409@nixpkgs.nixlore.dev>
In-Reply-To: <103939.rc538103731@nixpkgs.nixlore.dev>
References: <103939@nixpkgs.nixlore.dev> <103939.rc538103731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103939#discussion_r538464409
X-GitHub-Login: rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/remote/nice-dcv-client/default.nix b/pkgs/applications/networking/remote/nice-dcv-client/default.nix
> @@ -0,0 +1,89 @@
> [...]
> +      url = "https://d1uj6qtbmh3dt5.cloudfront.net/2020.2/Clients/nice-dcv-viewer-${version}.el8.x86_64.rpm";
> +      sha256 = "sha256-SUpfHd/Btc07cfjc3zx5I5BiNatr/c4E2/mfJuU4R1E=";
> +    };
> +
> +  nativeBuildInputs = [ autoPatchelfHook python3Packages.rpm ];
> +  unpackPhase = ''
> +    rpm2cpio $src | ${cpio}/bin/cpio -idm
> +    echo "pwd = $(pwd)"

yep, fixed and force-pushed.
