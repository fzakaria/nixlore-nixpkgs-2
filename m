From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lanzaboote-stub: init at 0.3.0
Date: Thu, 12 Oct 2023 05:35:30 +0000
Message-ID: <231951.rc1356076919@nixpkgs.nixlore.dev>
In-Reply-To: <231951@nixpkgs.nixlore.dev>
References: <231951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231951#discussion_r1356076919
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/lanzaboote/tool.nix b/pkgs/tools/system/lanzaboote/tool.nix
> @@ -0,0 +1,56 @@
> [...]
> +  nativeCheckInputs = [
> +    binutils-unwrapped
> +    sbsigntool
> +  ];
> +
> +  passthru = {
> +    stub = uefiPkgs.lanzaboote-stub;
> +  };

It's not worth it to do all the ad-hoc bootstrapping stuff just for a `passthru`. Sever this, and leave it to the NixOS module to correctly combine the correct `lanzboot` and `lanzaboot-stub` versions together.
