From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bencode: init at 0.5.0
Date: Sat, 05 Nov 2022 13:20:22 +0000
Message-ID: <199662.rc1014634960@nixpkgs.nixlore.dev>
In-Reply-To: <199662.rc1014629002@nixpkgs.nixlore.dev>
References: <199662@nixpkgs.nixlore.dev> <199662.rc1014629002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199662#discussion_r1014634960
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/bencode/default.nix b/pkgs/development/libraries/bencode/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +  meta = with lib; {
> +    description = "A header-only C++20 bencode serialization/deserialization library";
> +    homepage = "https://github.com/fbdtemme/bencode";
> +    changelog = "https://github.com/fbdtemme/bencode/blob/${src.rev}/CHANGELOG.md";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ azahi ];
> +    platforms = platforms.unix;
> +    broken = stdenv.isLinux && stdenv.isAarch64;

Yes. Looks like it's broken on these targets because of the missing support for C++20. It's possible to test out different `stdenv` versions here and make it work but I don't have access to AArch64 or Darwin and I don't feel like waiting for ofborg to build these, so I'll just mark it as broken. Hopefully someone will fix that in the future.
