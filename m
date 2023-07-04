From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tlsclient: init at 1.5, pam_dp9ik: init at 1.5
Date: Tue, 04 Jul 2023 20:26:05 +0000
Message-ID: <240960.rc1252339888@nixpkgs.nixlore.dev>
In-Reply-To: <240960.patch.5f97e78c64c6@nixpkgs.nixlore.dev>
References: <240960@nixpkgs.nixlore.dev> <240960.patch.5f97e78c64c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240960#discussion_r1252339888
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/pam_dp9ik/default.nix b/pkgs/os-specific/linux/pam_dp9ik/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +, pam
> +}:
> +
> +stdenv.mkDerivation rec {
> +  inherit (tlsclient) src;
> +
> +  pname = "pam_dp9ik";
> +  version = "unstable-2022-12-20";

```suggestion
  pname = "pam_dp9ik";
  inherit (tlsclient) src version;
```
since it is the same source, it is also the same version
