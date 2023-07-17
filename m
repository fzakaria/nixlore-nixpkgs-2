From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add derivation for firefox-bin on macOS
Date: Mon, 17 Jul 2023 16:11:47 +0000
Message-ID: <194908.rc1265594209@nixpkgs.nixlore.dev>
In-Reply-To: <194908.patch.a165bb948013@nixpkgs.nixlore.dev>
References: <194908@nixpkgs.nixlore.dev> <194908.patch.a165bb948013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194908#discussion_r1265594209
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox-bin/default.nix b/pkgs/applications/networking/browsers/firefox-bin/default.nix
> @@ -214,4 +103,138 @@ stdenv.mkDerivation {
> [...]
> +      '';
> +
> +    passthru.binaryName = "firefox";
> +    passthru.libName = "firefox-bin-${version}";
> +    passthru.execdir = "/bin";
> +    passthru.ffmpegSupport = true;
> +    passthru.gssSupport = true;
> +    passthru.updateScript = updateScript;

```suggestion
    passthru = {
      binaryName = "firefox";
      libName = "firefox-bin-${version}";
      execdir = "/bin";
      ffmpegSupport = true;
      gssSupport = true;
      inherit updateScript;
    };
```
