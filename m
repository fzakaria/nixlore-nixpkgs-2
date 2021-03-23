From: "dnr" <dnr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gphotos-sync: init at 2.14.2
Date: Tue, 23 Mar 2021 02:54:39 +0000
Message-ID: <116570.rc599225248@nixpkgs.nixlore.dev>
In-Reply-To: <116570@nixpkgs.nixlore.dev>
References: <116570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116570#discussion_r599225248
X-GitHub-Login: dnr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/plum_py/default.nix b/pkgs/development/python-modules/plum_py/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  src = fetchFromGitLab {
> +    owner = "dangass";
> +    repo = "plum";
> +    rev = "6a9ff863c0e9fa21f7b2230d25402155a5522e4b";
> +    sha256 = "1iv62yb704c61b0dvsmyp3j6xpbmay532g9ny4pw4zbg3l69vd5j";
> +  };
> +
> +  patchPhase = ''

So, this package has some failing tests. The specific failures are just some changes in the exact value of `repr` on some enums. The code actually has a special case to fix up these repr values, but it's disabled for >= python 3.7 for some reason. This just enables it for all versions (it's harmless if it's not needed).

I filed this with upstream here: https://gitlab.com/dangass/plum/-/issues/126

Is this the sort of thing that's acceptable in nixpkgs, or do I have to wait for upstream to fix it?
