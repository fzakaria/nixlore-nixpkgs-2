From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/vmware-host: init at 16.2.3
Date: Sat, 30 Apr 2022 14:40:42 +0000
Message-ID: <169966.rc862362740@nixpkgs.nixlore.dev>
In-Reply-To: <169966.patch.59e6af3dc14f@nixpkgs.nixlore.dev>
References: <169966@nixpkgs.nixlore.dev> <169966.patch.59e6af3dc14f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169966#discussion_r862362740
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/vmware/default.nix b/pkgs/os-specific/linux/vmware/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "vmware-modules";
> +  version = "16.2.3-${kernel.version}";
> +
> +  src = fetchFromGitHub {
> +    owner = "mkubecek";
> +    repo = "vmware-host-modules";
> +    rev = "4af1a71978962f9805fe2e7e6ceb05c24f42c7f0";

Also related to the version change review:
```suggestion
    rev = "w${vmware-workstation.version}-k5.17";
```
I see this commit SHA is referencing this [tag](https://github.com/mkubecek/vmware-host-modules/releases/tag/w16.2.3-k5.17). As you would pick vmware-workstation to get the version, maybe you could use it here too to make it easier for any version update.
