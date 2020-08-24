From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.userpath: init at 1.4.1
Date: Mon, 24 Aug 2020 03:46:51 +0000
Message-ID: <96114.rc475326820@nixpkgs.nixlore.dev>
In-Reply-To: <96114.patch.596b997accb4@nixpkgs.nixlore.dev>
References: <96114@nixpkgs.nixlore.dev> <96114.patch.596b997accb4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96114#discussion_r475326820
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/userpath/default.nix b/pkgs/development/python-modules/userpath/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256="0mfjmvx286z1dmnrc7bm65x8gj8qrmkcyagl0vf5ywfq0bm48591";
> +  };
> +
> +  propagatedBuildInputs = [ click distro ];
> +
> +  doCheck = false;

it's still odd to see tests disabled, please give a comment as to why:

```
  # test suite is difficult to emulate in sandbox due to shell manipulation
```
