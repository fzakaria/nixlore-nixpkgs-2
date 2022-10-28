From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_obs-studio-plugins.obs-hyperion:_fix_Function_c?= =?utf-8?q?alled_without_required=E2=80=A6?=
Date: Fri, 28 Oct 2022 11:33:58 +0000
Message-ID: <198198.rc1007965442@nixpkgs.nixlore.dev>
In-Reply-To: <198198.patch.a34fb665ea4d@nixpkgs.nixlore.dev>
References: <198198@nixpkgs.nixlore.dev> <198198.patch.a34fb665ea4d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198198#discussion_r1007965442
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/obs-studio/plugins/obs-hyperion/default.nix b/pkgs/applications/video/obs-studio/plugins/obs-hyperion/default.nix
> @@ -1,20 +1,26 @@
> [...]
> -  src = fetchFromGitLab {
> +  src = fetchFromGitHub {
>      owner = "hyperion-project";
>      repo = "hyperion-obs-plugin";
> -    rev = "v${version}";
> -    sha256 = "sha256-Si+TGYWpNPtUUFT+M571lCYslPyeYX92MdYV2EGgcyQ=";
> +    rev = version;
> +    sha256 = "sha256-pfWfJWuIoa+74u5J76/GE+OuHkksbwOAPfsR9OGX3L4=";

Requires submodule see https://github.com/hyperion-project/hyperion-obs-plugin/issues/7

Preferred way would be to symlink our flatbuffers.
