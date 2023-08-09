From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Waf: refactor
Date: Wed, 09 Aug 2023 14:12:05 +0000
Message-ID: <243758.rc1288552644@nixpkgs.nixlore.dev>
In-Reply-To: <243758.patch.d192594c5096@nixpkgs.nixlore.dev>
References: <243758@nixpkgs.nixlore.dev> <243758.patch.d192594c5096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243758#discussion_r1288552644
X-GitHub-Login: doronbehar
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

So this makes the executables there `patchShebangs` automatically? Please continue the sentence in the comment.
