From: "bertof" <bertof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nfd: init at 0.7.1
Date: Wed, 10 Nov 2021 13:44:35 +0000
Message-ID: <144010.rc746599850@nixpkgs.nixlore.dev>
In-Reply-To: <144010.rc746213990@nixpkgs.nixlore.dev>
References: <144010@nixpkgs.nixlore.dev> <144010.rc746213990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144010#discussion_r746599850
X-GitHub-Login: bertof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nfd/default.nix b/pkgs/servers/nfd/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +  version = "0.7.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "named-data";
> +    repo = lib.toUpper pname;
> +    rev = "NFD-${version}";
> +    sha256 = "1l9bchj8c68r6qw4vr1kc96jgxl0vpqa2vjkvy1xmhz92sivr6gi";
> +    fetchSubmodules = withWebSocket;

You're right, the hash would change. I'll make it fetch the submodules unconditionally.
