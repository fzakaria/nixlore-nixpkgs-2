From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pync: enable for python3 and update checkInputs
Date: Fri, 16 Jul 2021 22:12:13 +0000
Message-ID: <130402.rc671549055@nixpkgs.nixlore.dev>
In-Reply-To: <130402.patch.d5285e245f1c@nixpkgs.nixlore.dev>
References: <130402@nixpkgs.nixlore.dev> <130402.patch.d5285e245f1c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130402#discussion_r671549055
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pync/default.nix b/pkgs/development/python-modules/pync/default.nix
> @@ -9,14 +9,14 @@
> [...]
>  
>    src = fetchPypi {
>      inherit pname version;
>      sha256 = "38b9e61735a3161f9211a5773c5f5ea698f36af4ff7f77fa03e8d1ff0caa117f";
>    };
>  
>    buildInputs = [ pkgs.coreutils ];
> +  checkInputs = [ pkgs.which ];

referencing pkgs is highly discourage, as it makes overriding very difficult, do you mind doing:
```suggestion
  nativeBuildInputs = [ coreutils ];
  checkInputs = [ which ];
```

and in `python-packages.nix`
```
pync = callPackage ../development/python-modules/pync {
  inherit (pkgs) coreutils which;
};
```
