From: "ahldr" <ahldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scli: init at 0.6.1
Date: Sun, 09 May 2021 19:46:46 +0000
Message-ID: <122315.rc628934626@nixpkgs.nixlore.dev>
In-Reply-To: <122315.rc628929923@nixpkgs.nixlore.dev>
References: <122315@nixpkgs.nixlore.dev> <122315.rc628929923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122315#discussion_r628934626
X-GitHub-Login: ahldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/scli/default.nix b/pkgs/applications/misc/scli/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +    owner = "isamert";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "1q2p0i4ar5xlpj4nbhadj67k9r7m7ph2x15q8zlw9bch6lixv8rg";
> +  };
> +  propagatedBuildInputs = [ signal-cli urwid urwid-readline dbus ];
> +  dontBuild = true;
> +  doCheck = false;

Unfortunately scli tries to create a ~/.local/share/scli directory upon initial run, which nix freaks out about:
https://gist.github.com/alex-eyre/dd3a0a8d8c132715725d703bd9841dac
I don't know if there's anything we can do about that :/
