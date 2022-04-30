From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/vmware-host: init at 16.2.3
Date: Sat, 30 Apr 2022 17:11:03 +0000
Message-ID: <169966.rc862377298@nixpkgs.nixlore.dev>
In-Reply-To: <169966.patch.e1da7f4d4483@nixpkgs.nixlore.dev>
References: <169966@nixpkgs.nixlore.dev> <169966.patch.e1da7f4d4483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169966#discussion_r862377298
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/vmware-workstation/default.nix b/pkgs/applications/virtualization/vmware-workstation/default.nix
> @@ -0,0 +1,419 @@
> [...]
> +in stdenv.mkDerivation rec {
> +  pname = "vmware-workstation";
> +  version = "16.2.3";
> +  build = "19376536";
> +
> +  buildInputs = [ libxslt libxml2 libuuid gdbm3 readline xz bzip2 cups glibc libaio vulkan-loader alsa-lib libpulseaudio libGL numactl libX11 libXi kmod ];
> +  nativeBuildInputs = [ python3 vmware-unpack-env autoPatchelfHook makeWrapper ]
> +  ++ lib.optional (enableInstaller) sqlite;

```suggestion
  ++ lib.optional enableInstaller sqlite;
```
Those are optional.
