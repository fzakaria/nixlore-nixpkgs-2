From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tts: 0.0.12 -> 0.0.13
Date: Sun, 16 May 2021 03:58:39 +0000
Message-ID: <123016.rc633037633@nixpkgs.nixlore.dev>
In-Reply-To: <123016.rc633023733@nixpkgs.nixlore.dev>
References: <123016@nixpkgs.nixlore.dev> <123016.rc633023733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123016#discussion_r633037633
X-GitHub-Login: mweinelt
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

They could set lower bounds, but I don't think they will be receptive to our needs tbh, because it will cause them issues when new versions break tts.
