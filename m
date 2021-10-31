From: "bertof" <bertof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nfd: init at 0.7.1
Date: Sun, 31 Oct 2021 23:16:36 +0000
Message-ID: <144010.rc739890604@nixpkgs.nixlore.dev>
In-Reply-To: <144010.rc739887545@nixpkgs.nixlore.dev>
References: <144010@nixpkgs.nixlore.dev> <144010.rc739887545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144010#discussion_r739890604
X-GitHub-Login: bertof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nfd/default.nix b/pkgs/servers/nfd/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +  inherit pname version;
> +
> +  src = fetchFromGitHub {
> +    owner = "named-data";
> +    repo = lib.toUpper pname;
> +    rev = "${lib.toUpper pname}-${version}";
> +    sha256 = "1l9bchj8c68r6qw4vr1kc96jgxl0vpqa2vjkvy1xmhz92sivr6gi";
> +    fetchSubmodules = withWebSocket;

Websocketpp is 0.8.1 in nixpkgs while this project uses 0.8.1-hotfix. The [changelist](https://github.com/cawka/websocketpp/tags) shows the hotfix is to support boost 17.
