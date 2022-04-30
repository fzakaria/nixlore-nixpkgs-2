From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/vmware-host: init at 16.2.3
Date: Sat, 30 Apr 2022 14:26:48 +0000
Message-ID: <169966.rc862361423@nixpkgs.nixlore.dev>
In-Reply-To: <169966.patch.59e6af3dc14f@nixpkgs.nixlore.dev>
References: <169966@nixpkgs.nixlore.dev> <169966.patch.59e6af3dc14f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169966#discussion_r862361423
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/vmware/default.nix b/pkgs/os-specific/linux/vmware/default.nix
> @@ -0,0 +1,49 @@
> +{ lib, stdenv, fetchFromGitHub, kernel, kmod, gnugrep }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "vmware-modules";
> +  version = "16.2.3-${kernel.version}";

```suggestion
{ lib, stdenv, fetchFromGitHub, kernel, kmod, gnugrep, vmware-workstation }:

stdenv.mkDerivation rec {
  pname = "vmware-modules";
  version = "${vmware-workstation.version}-${kernel.version}";
```

This can be helpful for when there is an update on vmware-workstation, so the kernel would already reflect the new version.
