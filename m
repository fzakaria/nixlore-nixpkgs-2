From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] devito: init at unstable-2022-04-22
Date: Mon, 11 Apr 2022 09:11:26 +0000
Message-ID: <165484.rc847110147@nixpkgs.nixlore.dev>
In-Reply-To: <165484.rc836361085@nixpkgs.nixlore.dev>
References: <165484@nixpkgs.nixlore.dev> <165484.rc836361085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165484#discussion_r847110147
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/codepy/default.nix b/pkgs/development/python-modules/codepy/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "384f22c37fe987c0ca71951690c3c2fd14dacdeddbeb0fde4fd01cd84859c94e";
> +  };
> +
> +  buildInputs = [ pytools numpy appdirs six cgen ];
> +

I think we want to do

```nix
preCheck = ''
  export HOME=$(mktemp -d)
'';
```
