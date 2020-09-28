From: "Sohalt" <Sohalt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] photoprism: init at 2020-09-21
Date: Mon, 28 Sep 2020 16:21:19 +0000
Message-ID: <99016.rc496076207@nixpkgs.nixlore.dev>
In-Reply-To: <99016.patch.72a1547b4a91@nixpkgs.nixlore.dev>
References: <99016@nixpkgs.nixlore.dev> <99016.patch.72a1547b4a91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99016#discussion_r496076207
X-GitHub-Login: Sohalt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/photoprism/default.nix b/pkgs/servers/web-apps/photoprism/default.nix
> @@ -0,0 +1,127 @@
> [...]
> +  fetchModel = {name, sha256}:
> +  fetchzip {
> +    inherit sha256;
> +    url = "https://dl.photoprism.org/tensorflow/${name}.zip";
> +    stripRoot = false;
> +  };
> +
> +  nasnet = fetchModel {

This fetches the pretrained tensorflow models for classifying images.
The models don't have a stable URL, so I'm not sure how to best handle that. We could upload the models to archive.org.
In addition the models are quite large (~40MB and ~90MB), so I'm not sure if we should include them in the derivation at all.
