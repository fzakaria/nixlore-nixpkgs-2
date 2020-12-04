From: "RaghavSood" <RaghavSood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quickfix: init at 1.15.1
Date: Fri, 04 Dec 2020 05:19:43 +0000
Message-ID: <105843.rc535843132@nixpkgs.nixlore.dev>
In-Reply-To: <105843.patch.d9c217495ce0@nixpkgs.nixlore.dev>
References: <105843@nixpkgs.nixlore.dev> <105843.patch.d9c217495ce0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105843#discussion_r535843132
X-GitHub-Login: RaghavSood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/quickfix/default.nix b/pkgs/development/libraries/quickfix/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +    owner = "${name}";
> +    repo = "${name}";
> +    rev =  "v${version}";
> +    sha256 = "1fgpwgvyw992mbiawgza34427aakn5zrik3sjld0i924a9d17qwg";
> +  };
> +
> +  # This ugly mess is to not build or link the unittests, which do not compile with c++17
> +  preConfigure = ''

These substitutions might be better as a patch - replacing partial lines is kind of flaky, and could easily break if upstream changes the files in trivial ways.

Having it as a patch gives a much clearer indication of what the original source was and what the intended change is
