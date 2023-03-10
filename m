From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pufferpanel: 2.2.0 -> v2.6.6
Date: Fri, 10 Mar 2023 05:34:31 +0000
Message-ID: <220407.rc1131965591@nixpkgs.nixlore.dev>
In-Reply-To: <220407.rc1131829498@nixpkgs.nixlore.dev>
References: <220407@nixpkgs.nixlore.dev> <220407.rc1131829498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220407#discussion_r1131965591
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/pufferpanel/default.nix b/pkgs/servers/pufferpanel/default.nix
> @@ -2,23 +2,54 @@
> [...]
> +  ];
>  
>    src = fetchFromGitHub {
>      owner = "pufferpanel";
>      repo = pname;
> -    rev = "v${version}";
> -    sha256 = "1ifig8ckjlg47wj0lfk4q941dan7llb1i5l76akcpjq726b2j8lh";
> +    rev = "cd0016247711ce7197e0a141decc895119239ed5"; # "v${version}"

It looks like [elsewhere](https://github.com/ckiee/nixpkgs/blob/b5eda8810115633af15ad39228384e25c123bf51/pkgs/applications/networking/cluster/kyverno/default.nix#L17) (there's a few other matches, not a ton of them though) we stick the version in the commit hole, or in this one case, [set it to a dummy value](https://github.com/ckiee/nixpkgs/blob/b5eda8810115633af15ad39228384e25c123bf51/pkgs/applications/networking/cluster/hubble/default.nix#L19). 

I think one of those would be better, maybe also stick on a `-nixpkgs` on one of them to give any fellow future debuggers a hint, if you want.
