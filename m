From: "ahldr" <ahldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scli: init at 0.6.1
Date: Sun, 09 May 2021 19:40:01 +0000
Message-ID: <122315.rc628933883@nixpkgs.nixlore.dev>
In-Reply-To: <122315.rc628930488@nixpkgs.nixlore.dev>
References: <122315@nixpkgs.nixlore.dev> <122315.rc628930488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122315#discussion_r628933883
X-GitHub-Login: ahldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/scli/default.nix b/pkgs/applications/misc/scli/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +    sha256 = "1q2p0i4ar5xlpj4nbhadj67k9r7m7ph2x15q8zlw9bch6lixv8rg";
> +  };
> +  propagatedBuildInputs = [ signal-cli urwid urwid-readline dbus ];
> +  dontBuild = true;
> +  doCheck = false;
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    install -m755 -D scli $out/bin/scli

Would this make the binary signal-cli available to the user or just to the scli program itself? The issue that I've run into is that scli expects the user to have access to signal-cli to perform certain auth tasks, e.g.
```
$ signal-cli -u USERNAME register
```
now I think the program will work fine with the current implementation if the user already has a signal account, but I'm worried it might be confusing for the user if they have to manually install both? I don't know what precedent is here.
