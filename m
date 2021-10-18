From: "ilian" <ilian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reaper: 6.29 -> 6.38
Date: Mon, 18 Oct 2021 09:50:34 +0000
Message-ID: <141914.rc730755665@nixpkgs.nixlore.dev>
In-Reply-To: <141914.patch.97d32431b188@nixpkgs.nixlore.dev>
References: <141914@nixpkgs.nixlore.dev> <141914.patch.97d32431b188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141914#discussion_r730755665
X-GitHub-Login: ilian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/reaper/default.nix b/pkgs/applications/audio/reaper/default.nix
> @@ -17,12 +17,14 @@
> [...]
>    src = fetchurl {
> -    url = "https://www.reaper.fm/files/${lib.versions.major version}.x/reaper${builtins.replaceStrings ["."] [""] version}_linux_${stdenv.targetPlatform.qemuArch}.tar.xz";
> -    hash = if stdenv.isx86_64 then "sha256-DOul6J2Y7szy4+Q4SeO0uG6PSuU+MELE7ky8W3mSpTQ="
> -                              else "sha256-67iTi6bFlbQtyCjnPIjK8K/3aV+zaCsWBRCWmgYonM4=";
> +    url = "https://www.reaper.fm/files/${lib.versions.major version}.x/reaper${builtins.replaceStrings ["."] [""] version}_linux_${stdenv.hostPlatform.qemuArch}.tar.xz";
> +    hash = {
> +      x86_64-linux = "sha256-xZz9jVcqBkZqvFED3NkRX/+az/ERxC0OBfASM+t1aug=";
> +      aarch64-linux = "sha256-osEe4xraK+ZaPgbUse1bVH9AclgRq8rULir1+HVJ+XE=";

```suggestion
      x86_64-linux = "sha256-K5EnrmzP8pyW9dR1fbMzkPzpS6aHm8JF1+m3afnH4rU=";
      aarch64-linux = "sha256-6wNWDXjQNyfU2l9Xi9JtmAuoKtHuIY5cvNMjYkwh2Sk=";
```
