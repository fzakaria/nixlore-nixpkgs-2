From: "rogarb" <rogarb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] inotify-tools: add fanotify support and refactor package expression
Date: Tue, 06 Jun 2023 09:52:28 +0000
Message-ID: <233767.rc1219315170@nixpkgs.nixlore.dev>
In-Reply-To: <233767.rc1219234030@nixpkgs.nixlore.dev>
References: <233767@nixpkgs.nixlore.dev> <233767.rc1219234030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233767#discussion_r1219315170
X-GitHub-Login: rogarb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/inotify-tools/default.nix b/pkgs/development/tools/misc/inotify-tools/default.nix
> @@ -11,6 +11,10 @@ stdenv.mkDerivation rec {
>      sha256 = "sha256-EYWVSgwoMjAlc/V5kv+2jfxEqWVW/lEoIxVd+ctEMsk=";
>    };
>  
> +  configureFlags = [
> +    (lib.enableFeature fanotifySupport "fanotify")

I don't see any reason why not to enable by default.
I didn't enable it by default because I didn't want to change the default behaviour.
As it depends on a kernel feature (CONFIG_FANOTIFY, which is available since kernel 5.9 according to [1](https://github.com/inotify-tools/inotify-tools/pull/134)), it might be better to condition it to this feature being activated in the kernel config. For the record, it is enabled in the NixOS kernel pkgs.linuxKernel.packages.linux_latest_libre default configuration which I am using.
