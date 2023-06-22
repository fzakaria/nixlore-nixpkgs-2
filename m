From: "apfelkuchen6" <apfelkuchen6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpd-notification: init at 0.8.7
Date: Thu, 22 Jun 2023 08:48:39 +0000
Message-ID: <239104.rc1238210813@nixpkgs.nixlore.dev>
In-Reply-To: <239104.patch.1009283759da@nixpkgs.nixlore.dev>
References: <239104@nixpkgs.nixlore.dev> <239104.patch.1009283759da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239104#discussion_r1238210813
X-GitHub-Login: apfelkuchen6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/mpd-notification/default.nix b/pkgs/tools/audio/mpd-notification/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +    rev = "0.8.7";
> +    hash = "sha256-lBvx2eYxFJUAxR1LrjWHZUeAo+WnQKmPYJVAJTeXqHY=";
> +  };
> +
> +  buildInputs = [
> +    libglibutil
> +    pkg-config
> +    iniparser

As far as I can tell, `libglibutil` is not used.

`pkg-config` should go into `nativeBuildInputs` as it needs to run on the build system (i.e. when cross-compiling).
