From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] check-zfs: init at 2.0
Date: Sat, 16 Jul 2022 12:36:52 +0000
Message-ID: <181596.rc922675737@nixpkgs.nixlore.dev>
In-Reply-To: <181596.rc922614590@nixpkgs.nixlore.dev>
References: <181596@nixpkgs.nixlore.dev> <181596.rc922614590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181596#discussion_r922675737
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/nagios/plugins/zfs.nix b/pkgs/servers/monitoring/nagios/plugins/zfs.nix
> @@ -0,0 +1,41 @@
> [...]
> +  };
> +
> +  buildInputs = [ python3 zfs sudo ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    substituteInPlace ${pname}.py \

First, it is ugly. Not a good technical reason, I know, but aesthetics is important.

Second, it is not always that the installed program name has the same name as the project name.
The most common example I can provide is a fork.
Indeed some people fork abandoned projects, changing their `pname` but keeping the file tree mostly intact. If by any reason we Nix packagers decide to change for such a "revamped fork", such ${pname} parameterization will be patched.

Third, usually we avoid unneeded and/or excessive parameterization (does this word exist?). 
`version` is parameterized because it usually composes useful and changing resources as links, tags, changelogs and alike, whereas `pname` does not have the same relationship with the code.
