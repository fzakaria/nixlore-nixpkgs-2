From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scli: init at 0.6.1
Date: Tue, 18 May 2021 00:37:23 +0000
Message-ID: <122315.rc633952259@nixpkgs.nixlore.dev>
In-Reply-To: <122315.patch.20bb6ae50695@nixpkgs.nixlore.dev>
References: <122315@nixpkgs.nixlore.dev> <122315.patch.20bb6ae50695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122315#discussion_r633952259
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/scli/default.nix b/pkgs/applications/misc/scli/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  };
> +  propagatedBuildInputs = [ signal-cli urwid urwid-readline dbus ];
> +  dontBuild = true;
> +  checkPhase = ''
> +    # scli attempts to write to these directories, make sure they're writeable
> +    export XDG_DATA_HOME=$(mktemp -d)
> +    export XDG_CONFIG_HOME=$(mktemp -d)
> +    chmod +x ./scli

That +x is missing on the installed binary, right?
