From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] citra: rename to citra-nightly, init citra-canary
Date: Tue, 17 May 2022 22:54:56 +0000
Message-ID: <173433.rc875328318@nixpkgs.nixlore.dev>
In-Reply-To: <173433.patch.4dd8c9218ef9@nixpkgs.nixlore.dev>
References: <173433@nixpkgs.nixlore.dev> <173433.patch.4dd8c9218ef9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173433#discussion_r875328318
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/citra/default.nix b/pkgs/applications/emulators/citra/default.nix
> @@ -1,93 +1,45 @@
> [...]
> +  compat-list = fetchurl {
> +    name = "citra-compat-list";
> +    url = "https://web.archive.org/web/20220502114622/https://api.citra-emu.org/gamedb/";
> +    sha256 = "sha256-blIlaYaUQjw7Azgg+Dd7ZPEQf+ddZMO++Yxinwe+VG0=";
> +  };
> +in {
> +  nightly = libsForQt5.callPackage ./generic.nix rec {
> +    pname = "citra-${branch}";

Just for readabilities sake:
```suggestion
    pname = "citra-nightly";
```

(Same goes for canary)
