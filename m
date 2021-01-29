From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.keystone-engine: init at 0.9.2
Date: Fri, 29 Jan 2021 20:50:10 +0000
Message-ID: <111160.rc567086192@nixpkgs.nixlore.dev>
In-Reply-To: <111160.patch.6e1880584770@nixpkgs.nixlore.dev>
References: <111160@nixpkgs.nixlore.dev> <111160.patch.6e1880584770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111160#discussion_r567086192
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/keystone-engine/default.nix b/pkgs/development/python-modules/keystone-engine/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  version = "0.9.2";
> +
> +  src = fetchPypi {
> +   inherit pname version;
> +   sha256 = "1xahdr6bh3dw5swrc2r8kqa8ljhqlb7k2kxv5mrw5rhcmcnzcyig";
> +  };
> +
> +  preConfigure = if stdenv.isDarwin then ''

Please do not conditional patch this if it does not break the linux build. This easily bit rots over time and we try to avoid this.
