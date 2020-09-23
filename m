From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] littlegptracker: init at unstable-2019-04-14
Date: Wed, 23 Sep 2020 17:00:46 +0000
Message-ID: <91766.rc493749020@nixpkgs.nixlore.dev>
In-Reply-To: <91766.rc484711464@nixpkgs.nixlore.dev>
References: <91766@nixpkgs.nixlore.dev> <91766.rc484711464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91766#discussion_r493749020
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/littlegptracker/0002-Set-the-initial-directory-to-the-current-directory.patch b/pkgs/applications/audio/littlegptracker/0002-Set-the-initial-directory-to-the-current-directory.patch
> @@ -0,0 +1,27 @@
> [...]
> +--- a/sources/Adapters/DEB/System/DEBSystem.cpp
> ++++ b/sources/Adapters/DEB/System/DEBSystem.cpp
> +@@ -54,7 +54,7 @@ void DEBSystem::Boot(int argc,char **argv) {
> + 	}
> + 	Path::SetAlias("bin",dirname(buff)) ;
> +
> +-	Path::SetAlias("root","bin:..") ;
> ++	Path::SetAlias("root",".") ;

It's probably like this because I'm guessing this program is mostly installed to / executed from an user directory, but using cwd could work for both, so good idea, I'll propose it!
