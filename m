From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/typesense: init at 0.24.1
Date: Sat, 22 Jul 2023 14:19:09 +0000
Message-ID: <244233.rc1271302276@nixpkgs.nixlore.dev>
In-Reply-To: <244233.rc1271299349@nixpkgs.nixlore.dev>
References: <244233@nixpkgs.nixlore.dev> <244233.rc1271299349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244233#discussion_r1271302276
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/search/typesense/default.nix b/pkgs/servers/search/typesense/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +    inherit hash;
> +  };
> +
> +  nativeBuildInputs = [
> +    autoPatchelfHook
> +  ];
> +
> +  sourceRoot = ".";

Because unfortunately the upstream tar.gz contains no subdirectories, and instead has the files directly on the toplevel. So without this there will be a `unpacker appears to have produced no directories`
