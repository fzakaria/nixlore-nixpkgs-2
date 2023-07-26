From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-credential-manager: 2.1.2 -> 2.2.2
Date: Wed, 26 Jul 2023 12:35:20 +0000
Message-ID: <245442.rc1274891762@nixpkgs.nixlore.dev>
In-Reply-To: <245442.rc1274408104@nixpkgs.nixlore.dev>
References: <245442@nixpkgs.nixlore.dev> <245442.rc1274408104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245442#discussion_r1274891762
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-credential-manager/default.nix b/pkgs/applications/version-management/git-credential-manager/default.nix
> @@ -7,38 +7,49 @@
> [...]
> +, testers
>  , withGuiSupport ? true
>  , withLibsecretSupport ? true
>  , withGpgSupport ? true
>  }:
>  
> +# note: requires sandbox to be disabled on MacOS, so that
> +# .NET can find `/usr/bin/codesign` to sign the compiled binary

As far as I can tell, upstream is only doing codesigning in the GitHub action. I have the sandbox set to relaxed on Darwin, and git-credential-manager builds, but it crashes when I run it because it’s not signed at all. It should be possible to use darwin.sigtool’s `codesign` in a `postFixup` to ad hoc sign the resulting binary. 

Also, Is it possible to use `install_name_tool` to make it use libc++ from nixpkgs instead of the system one? Is that an artifact of creating a self-contained binary?
