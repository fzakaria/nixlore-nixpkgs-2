From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Waf: refactor
Date: Thu, 10 Aug 2023 00:35:42 +0000
Message-ID: <243758.rc1289394472@nixpkgs.nixlore.dev>
In-Reply-To: <243758.rc1288552644@nixpkgs.nixlore.dev>
References: <243758@nixpkgs.nixlore.dev> <243758.rc1288552644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243758#discussion_r1289394472
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/waf/default.nix b/pkgs/development/tools/build-managers/waf/default.nix
> @@ -1,44 +1,71 @@
> [...]
> -  nativeBuildInputs = [ python3 ensureNewerSourcesForZipFilesHook ];
> +  nativeBuildInputs = [
> +    ensureNewerSourcesForZipFilesHook
> +    python3
> +  ];
> +
> +  buildInputs = [
> +    # waf executable uses `#!/usr/bin/env python`

No, it just makes Python available at build time.
