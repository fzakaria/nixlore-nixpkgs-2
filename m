From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] fetchPythonRequirements: init (fixed output pypi fetcher)
Date: Sun, 02 May 2021 04:43:44 +0000
Message-ID: <121425.rc624616214@nixpkgs.nixlore.dev>
In-Reply-To: <121425.rc624554335@nixpkgs.nixlore.dev>
References: <121425@nixpkgs.nixlore.dev> <121425.rc624554335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121425#discussion_r624616214
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/fetch-python-requirements.nix b/pkgs/development/interpreters/python/fetch-python-requirements.nix
> @@ -0,0 +1,127 @@
> [...]
> +
> +        outputHashMode = "recursive";
> +        outputHashAlgo = "sha256";
> +        inherit outputHash;
> +
> +        nativeBuildInputs = with python3.pkgs; [ pythonWithMitmproxy pythonPip curl cacert ];
> +
> +        phases = [ "buildPhase" ];

See also https://github.com/NixOS/nixpkgs/issues/28910. Mainly the issue is that overriding phases drops `fixupPhase` which breaks most setup hooks. Similar results are caused by overriding `buildCommand` (ex. https://github.com/NixOS/nixpkgs/pull/96552).

But it might not be an issue for tools like this (not sure, maybe you want to run at least `patchShebangsAuto` in `fixupPhase`.
