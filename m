From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zxfer: init at 1.1.7
Date: Tue, 10 Jan 2023 02:01:56 +0000
Message-ID: <208338.rc1065268825@nixpkgs.nixlore.dev>
In-Reply-To: <208338.patch.72d43ddf5280@nixpkgs.nixlore.dev>
References: <208338@nixpkgs.nixlore.dev> <208338.patch.72d43ddf5280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208338#discussion_r1065268825
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/system/zxfer/default.nix b/pkgs/applications/system/zxfer/default.nix
> @@ -0,0 +1,80 @@
> [...]
> +    repo = pname;
> +    rev = "v${version}";
> +    hash = "sha256-11SQJcD3GqPYBIgaycyKkc62/diVKPuuj2Or97j+NZY=";
> +  };
> +
> +  buildPhase = ''
> +    substituteInPlace zxfer \
> +      --replace 'AWK=$( which awk )'     'AWK=${gawk}/bin/awk' \

Why not to put all of it as a buildInput plus a convenient makeWrapper?
