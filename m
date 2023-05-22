From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] k3s: init 1.27.1+k3s1; add 'builder' abstraction to allow 1.26 + 1.27 to share code
Date: Mon, 22 May 2023 08:15:03 +0000
Message-ID: <232963.rc1200128724@nixpkgs.nixlore.dev>
In-Reply-To: <232963.rc1200114333@nixpkgs.nixlore.dev>
References: <232963@nixpkgs.nixlore.dev> <232963.rc1200114333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232963#discussion_r1200128724
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/k3s/default.nix b/pkgs/applications/networking/cluster/k3s/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    k3sCNISha256 = "14mb3zsqibj1sn338gjmsyksbm0mxv9p016dij7zidccx2rzn6nl";
> +    containerdVersion = "1.6.19-k3s1";
> +    containerdSha256 = "12dwqh77wplg30kdi73d90qni23agw2cwxjd2p5lchq86mpmmwwr";
> +    criCtlVersion = "1.26.0-rc.0-k3s1";
> +  };
> +
> +  # 1_27 can be built with the same builder as 1_26
> +  k3s_1_27 = (callPackage k3s_1_26_builder { }) (import ./1_27/versions.nix) // {

My original intention was to name em after the first version they could build (i.e. "this is the builder for 1_26+", but you're right that it feels pretty weird.

I'll just rename it to 'builder', and we can add better names when we need more.

I do expect we'll need more builder versions at some point since upstream has made large enough packaging/building changes multiple times now. Most recently, changing traefik chart packaging pretty significantly.
