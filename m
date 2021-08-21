From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onlykey-agent: init at 1.0.2
Date: Sat, 21 Aug 2021 17:41:47 +0000
Message-ID: <134764.rc693381679@nixpkgs.nixlore.dev>
In-Reply-To: <134764.patch.8b8cd493ef8e@nixpkgs.nixlore.dev>
References: <134764@nixpkgs.nixlore.dev> <134764.patch.8b8cd493ef8e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134764#discussion_r693381679
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/onlykey-agent/default.nix b/pkgs/tools/security/onlykey-agent/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +
> +  propagatedBuildInputs = with python3Packages; [ lib-agent onlykey-cli ];
> +
> +  # move the python library into the sitePackages.
> +  postInstall = ''
> +    mkdir $out/${python3Packages.python.sitePackages}/onlykey_agent
> +    mv $out/bin/onlykey_agent.py $out/${python3Packages.python.sitePackages}/onlykey_agent/__init__.py
> +    chmod a-x $out/${python3Packages.python.sitePackages}/onlykey_agent/__init__.py

This shouldn't be necessary:

https://github.com/trustcrypto/onlykey-agent/blob/961d5449031cb743adb8d9465998c982213dcba9/setup.py#L35
