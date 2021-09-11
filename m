From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dm-tree: init at 0.1.6
Date: Sat, 11 Sep 2021 20:15:19 +0000
Message-ID: <137339.rc706664946@nixpkgs.nixlore.dev>
In-Reply-To: <137339.rc706607290@nixpkgs.nixlore.dev>
References: <137339@nixpkgs.nixlore.dev> <137339.rc706607290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137339#discussion_r706664946
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dm-tree/default.nix b/pkgs/development/python-modules/dm-tree/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +  pname = "dm-tree";
> +  version = "0.1.6";
> +  format = "wheel";
> +
> +  # At the time of writing (8/19/21), there are releases for 3.6-3.9. Supporting
> +  # all of them is a pain, so we focus on 3.9, the current nixpkgs python3
> +  # version.
> +  disabled = !isPy39;

EDIT: actually the real problem is that it requires bazel. Building python packages that require bazel is a huge PITA, cf. the tensorflow derivation 😬
