From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] littlegptracker: init at unstable-2019-04-14
Date: Tue, 08 Sep 2020 09:34:55 +0000
Message-ID: <91766.rc484784196@nixpkgs.nixlore.dev>
In-Reply-To: <91766.rc484711464@nixpkgs.nixlore.dev>
References: <91766@nixpkgs.nixlore.dev> <91766.rc484711464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91766#discussion_r484784196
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

Using the home directory is surely more work though :)
Also most gui programs show cwd when opening the file chooser
