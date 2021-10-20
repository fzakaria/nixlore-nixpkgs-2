From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reaper: 6.29 -> 6.38
Date: Wed, 20 Oct 2021 18:25:04 +0000
Message-ID: <141914.rc733039158@nixpkgs.nixlore.dev>
In-Reply-To: <141914.rc731789234@nixpkgs.nixlore.dev>
References: <141914@nixpkgs.nixlore.dev> <141914.rc731789234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141914#discussion_r733039158
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/reaper/default.nix b/pkgs/applications/audio/reaper/default.nix
> @@ -17,12 +17,14 @@
> [...]
> -    url = "https://www.reaper.fm/files/${lib.versions.major version}.x/reaper${builtins.replaceStrings ["."] [""] version}_linux_${stdenv.targetPlatform.qemuArch}.tar.xz";
> -    hash = if stdenv.isx86_64 then "sha256-DOul6J2Y7szy4+Q4SeO0uG6PSuU+MELE7ky8W3mSpTQ="
> -                              else "sha256-67iTi6bFlbQtyCjnPIjK8K/3aV+zaCsWBRCWmgYonM4=";
> +    url = "https://www.reaper.fm/files/${lib.versions.major version}.x/reaper${builtins.replaceStrings ["."] [""] version}_linux_${stdenv.hostPlatform.qemuArch}.tar.xz";
> +    hash = {
> +      x86_64-linux = "sha256-K5EnrmzP8pyW9dR1fbMzkPzpS6aHm8JF1+m3afnH4rU=";
> +      aarch64-linux = "sha256-6wNWDXjQNyfU2l9Xi9JtmAuoKtHuIY5cvNMjYkwh2Sk=";
> +    }.${stdenv.hostPlatform.system};

Do we need to do anything about this as long as `meta.platforms` matches this mapping?
When I remove x86_64-linux from `platforms` this error is thrown [here](https://github.com/NixOS/nixpkgs/blob/21.11-pre/pkgs/stdenv/generic/check-meta.nix#L199):
```
Package ‘reaper-6.38’ in /home/uj/nix/nixpkgs/pkgs/applications/audio/reaper/default.nix:77 is not supported on ‘x86_64-linux’, refusing to evaluate.
```
