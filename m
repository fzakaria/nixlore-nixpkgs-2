From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lemminx: init at 0.22.0
Date: Sun, 03 Sep 2023 18:03:57 +0000
Message-ID: <201885.rc1314296410@nixpkgs.nixlore.dev>
In-Reply-To: <201885.patch.5cbd1e9970fb@nixpkgs.nixlore.dev>
References: <201885@nixpkgs.nixlore.dev> <201885.patch.5cbd1e9970fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201885#discussion_r1314296410
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/lemminx/default.nix b/pkgs/development/tools/lemminx/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    sha256 = "sha256-cbRqdgYHHClnlTWgA1vBdbAT6EzD7ygvfM9Zppl5czo=";
> +  };
> +
> +  nativeBuildInputs = [ unzip autoPatchelfHook ];
> +  buildInputs = [ zlib ];
> +
> +  unpackPhase = ''
> +    unzip $src

I think this happens automatically if you put `unzip` into `nativeBuildInputs`. can you check if this works without this phase?
