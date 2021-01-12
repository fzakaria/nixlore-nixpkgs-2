From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] enum4linux-ng: init at 1.0.0
Date: Tue, 12 Jan 2021 18:09:03 +0000
Message-ID: <109091.rc555973890@nixpkgs.nixlore.dev>
In-Reply-To: <109091.patch.9df436f7a0da@nixpkgs.nixlore.dev>
References: <109091@nixpkgs.nixlore.dev> <109091.patch.9df436f7a0da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109091#discussion_r555973890
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/enum4linux-ng/default.nix b/pkgs/tools/security/enum4linux-ng/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +, samba
> +, stdenv
> +}:
> +
> +buildPythonApplication rec {
> +  pname = "enum4linux-ng";
> +  # https://github.com/cddmp/enum4linux-ng/issues/12
> +  version = "20210112-${stdenv.lib.strings.substring 0 7 rev}";

```suggestion
  version = "20210112-${lib.strings.substring 0 7 rev}";
```
