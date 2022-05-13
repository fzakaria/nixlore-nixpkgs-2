From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] beets: major refactoring
Date: Fri, 13 May 2022 09:20:50 +0000
Message-ID: <172032.rc872178221@nixpkgs.nixlore.dev>
In-Reply-To: <172032.rc870162923@nixpkgs.nixlore.dev>
References: <172032@nixpkgs.nixlore.dev> <172032.rc870162923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172032#discussion_r872178221
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/beets/default.nix b/pkgs/tools/audio/beets/default.nix
> @@ -39,6 +39,7 @@ lib.makeExtensible (self: {
>        hash = "sha256-yWwxYSzSSmx2UfCn0EBH23hQGZKSRn/c8ryvxLUeHdM=";
>      };
>      pluginOverrides = {
> +      # unstable has a new plugin, so we register it here.

> Because it defaults to `enable = !disableAllPlugins`.
> 

So why does the plugin `limit` defaults to `enable = !disableAllPlugins` where plugins like `alternatives` needs the `enable = true` argument? If `limit` was a builtin plugin, I'd expect to find it among the other list of builtin plugins. Perhaps the term `register` is not clear to me..

I implemented such a plugins / features Nix interface in `gnuradio` which IMHO is a bit easier to grasp. An example of how it's used is seen here:

https://github.com/NixOS/nixpkgs/blob/517109653f2d3a4f3cece5c15e3f24a4372d9997/pkgs/top-level/all-packages.nix#L26212-L26225
