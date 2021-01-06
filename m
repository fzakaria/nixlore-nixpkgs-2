From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dart: Add update script; update versions
Date: Wed, 06 Jan 2021 21:12:47 +0000
Message-ID: <105311.rc552963572@nixpkgs.nixlore.dev>
In-Reply-To: <105311.rc532130039@nixpkgs.nixlore.dev>
References: <105311@nixpkgs.nixlore.dev> <105311.rc532130039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105311#discussion_r552963572
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/dart/update.sh b/pkgs/development/interpreters/dart/update.sh
> @@ -0,0 +1,35 @@
> [...]
> +    [linux-x64]=x86_64-linux
> +    [linux-arm]=armv7l-linux
> +    [linux-arm64]=aarch64-linux
> +)
> +BASE="https://storage.googleapis.com/dart-archive/channels"
> +
> +TMP=sources.tmp.json
> +echo '' > $TMP

I think a better solution would be to use `mktemp` instead.

```
TMP=$(mktemp --suffix .tmp.json)
```

This will generate a file with a unique name.
