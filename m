From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] beets: major refactoring
Date: Wed, 11 May 2022 15:23:11 +0000
Message-ID: <172032.rc870456893@nixpkgs.nixlore.dev>
In-Reply-To: <172032.rc870162923@nixpkgs.nixlore.dev>
References: <172032@nixpkgs.nixlore.dev> <172032.rc870162923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172032#discussion_r870456893
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/beets/default.nix b/pkgs/tools/audio/beets/default.nix
> @@ -39,6 +39,7 @@ lib.makeExtensible (self: {
>        hash = "sha256-yWwxYSzSSmx2UfCn0EBH23hQGZKSRn/c8ryvxLUeHdM=";
>      };
>      pluginOverrides = {
> +      # unstable has a new plugin, so we register it here.

Because it defaults to `enable = !disableAllPlugins`.

That's what you want for builtin plug-ins. When you explicitly want to make sure something will be enabled, you set it to `enable = true` explicitly.
