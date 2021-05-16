From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tts: 0.0.12 -> 0.0.13
Date: Sun, 16 May 2021 03:41:55 +0000
Message-ID: <123016.rc633036424@nixpkgs.nixlore.dev>
In-Reply-To: <123016.rc633023733@nixpkgs.nixlore.dev>
References: <123016@nixpkgs.nixlore.dev> <123016.rc633023733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123016#discussion_r633036424
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/tts/default.nix b/pkgs/tools/audio/tts/default.nix
> @@ -12,61 +12,41 @@
> [...]
> -    sed -i -e 's!numpy==[^"]*!numpy!' requirements.txt setup.py
> -    sed -i -e 's!umap-learn==[^"]*!umap-learn!' requirements.txt setup.py
> -    # Not required for building/installation but for their development/ci workflow
> -    sed -i -e '/black/d' requirements.txt
> -    sed -i -e '/isor/d' requirements.txt
> -    sed -i -e '/pylint/d' requirements.txt
> -    sed -i -e '/cardboardlint/d' requirements.txt setup.py
> +    sed -i -e 's!librosa==[^"]*!librosa!' requirements.txt

The thing is we don't really want this to be pinned in any way as it will just cause problems in future.
