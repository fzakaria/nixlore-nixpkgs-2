From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-lfs: use buildGoModule
Date: Sun, 05 Jun 2022 00:17:57 +0000
Message-ID: <176180.rc889629078@nixpkgs.nixlore.dev>
In-Reply-To: <176180.rc889599257@nixpkgs.nixlore.dev>
References: <176180@nixpkgs.nixlore.dev> <176180.rc889599257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176180#discussion_r889629078
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-lfs/default.nix b/pkgs/applications/version-management/git-lfs/default.nix
> @@ -1,43 +1,56 @@
> [...]
>    subPackages = [ "." ];
>  
>    preBuild = ''
> -    pushd go/src/github.com/git-lfs/git-lfs
> -      go generate ./commands
> -    popd
> +    go generate ./commands
>    '';

I'm so sorry, my bad.
 This command is necessary for injecting help information into the commands. The same it's applied in ArchLinux https://github.com/archlinux/svntogit-community/commit/476c403f4cbfcb29e84a47130cef1d4797a09057. 
I'm reverting it to your original implementation. Thanks!
