From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add flutter support to nixpkgs
Date: Wed, 15 Dec 2021 01:36:18 +0000
Message-ID: <147107.rc769176934@nixpkgs.nixlore.dev>
In-Reply-To: <147107.rc762509585@nixpkgs.nixlore.dev>
References: <147107@nixpkgs.nixlore.dev> <147107.rc762509585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147107#discussion_r769176934
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/flutter/default.nix b/pkgs/build-support/flutter/default.nix
> @@ -0,0 +1,272 @@
> [...]
> +  buildPhase = ''
> +    runHook preBuild
> +
> +    # for some reason fluffychat build breaks without this - seems file gets overriden by some tool
> +    mv bla pubspec.yaml
> +
> +    flutter packages get --offline -v
> +    flutter build linux --release -v ${/*optionalStrings (target != null) (escapeShellArgs [ "-t" target ])*/""}

Flutter has targets which can be set to some dart file. I was thinking about implementing this
