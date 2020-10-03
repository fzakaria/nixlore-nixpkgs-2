From: "danielfullmer" <danielfullmer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] photoprism: init at 2020-09-21
Date: Sat, 03 Oct 2020 22:51:59 +0000
Message-ID: <99016.rc499188220@nixpkgs.nixlore.dev>
In-Reply-To: <99016.rc496076207@nixpkgs.nixlore.dev>
References: <99016@nixpkgs.nixlore.dev> <99016.rc496076207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99016#discussion_r499188220
X-GitHub-Login: danielfullmer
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

The size of the models doesn't bother me particularly.  You could also add an optional argument to the derivation to enable/disable them as well.  But you're right, we'd need a stable URL
