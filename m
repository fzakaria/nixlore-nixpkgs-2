From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: restore OpenCL support.
Date: Wed, 01 Sep 2021 18:41:13 +0000
Message-ID: <136402.rc700471321@nixpkgs.nixlore.dev>
In-Reply-To: <136402.patch.b41d29dd3172@nixpkgs.nixlore.dev>
References: <136402@nixpkgs.nixlore.dev> <136402.patch.b41d29dd3172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136402#discussion_r700471321
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
> @@ -124,12 +126,16 @@ self = stdenv.mkDerivation {
>      "-Dmicrosoft-clc=disabled" # Only relevant on Windows (OpenCL 1.2 API on top of D3D12)
>    ] ++ optionals stdenv.isLinux [
>      "-Dglvnd=true"
> +  ] ++ optionals enableOpenCL [
> +    "-Dgallium-opencl=icd"

Would be nice if we could briefly document such options. Maybe something like "Enable the gallium OpenCL frontend"?

Description:
```
option(
  'gallium-opencl',
  type : 'combo',
  choices : ['icd', 'standalone', 'disabled'],
  value : 'disabled',
  description : 'build gallium "clover" OpenCL frontend.',
)

```
