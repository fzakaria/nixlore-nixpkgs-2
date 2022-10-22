From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] osh-tool: init at 0.2.0
Date: Sat, 22 Oct 2022 15:57:24 +0000
Message-ID: <197076.rc1002515547@nixpkgs.nixlore.dev>
In-Reply-To: <197076.patch.d191dc4ff743@nixpkgs.nixlore.dev>
References: <197076@nixpkgs.nixlore.dev> <197076.patch.d191dc4ff743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197076#discussion_r1002515547
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/osh-tool/default.nix b/pkgs/development/tools/osh-tool/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  meta = with lib; {
> +    description =
> +      "A Tool for managing Open Source Hardware projects, taking care of meta-data and keeping the structure clean";
> +    homepage = "https://github.com/hoijui/osh-tool";
> +    license = lib.licenses.agpl3;
> +    platforms = nim.meta.platforms;
> +    maintainers = with maintainers; [ sourceindex ];
> +  };

If you add `mainProgram = "osh"` here then `nix run nixpkgs#osh-tool` just works, see https://nixos.org/manual/nixpkgs/unstable/#var-meta-mainProgram.
