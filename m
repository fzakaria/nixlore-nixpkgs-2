From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bitwarden: build from source
Date: Tue, 31 Jan 2023 08:56:48 +0000
Message-ID: <212712.rc1091626056@nixpkgs.nixlore.dev>
In-Reply-To: <212712.patch.c7e43a6aabf6@nixpkgs.nixlore.dev>
References: <212712@nixpkgs.nixlore.dev> <212712.patch.c7e43a6aabf6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212712#discussion_r1091626056
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/bitwarden/default.nix b/pkgs/tools/security/bitwarden/default.nix
> @@ -1,73 +1,117 @@
> [...]
> +    buildInputs = [
> +      glib
> +      gtk3
> +      libsecret
> +    ];
> +
> +    # Requires /etc/machine-id
> +    doCheck = false;

This can be hacked with libredirect: see https://github.com/NixOS/nixpkgs/pull/212682/files for example.
