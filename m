From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meson: Add `ninja` as a `propagatedBuildInputs`
Date: Thu, 08 Jul 2021 20:51:39 +0000
Message-ID: <129679.rc666510370@nixpkgs.nixlore.dev>
In-Reply-To: <129679.patch.3142b017390a@nixpkgs.nixlore.dev>
References: <129679@nixpkgs.nixlore.dev> <129679.patch.3142b017390a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129679#discussion_r666510370
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/meson/default.nix b/pkgs/development/tools/build-managers/meson/default.nix
> @@ -80,6 +82,8 @@ python3.pkgs.buildPythonApplication rec {
>  
>    nativeBuildInputs = [ installShellFiles ];
>  
> +  propagatedBuildInputs = [ ninja ];

Should be runnable on buildPlatform
```suggestion
  propagatedNativeBuildInputs = [ ninja ];
```
