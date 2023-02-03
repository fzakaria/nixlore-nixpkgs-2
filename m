From: "townsend2010" <townsend2010@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] multipass: init at 1.11.0
Date: Fri, 03 Feb 2023 18:53:00 +0000
Message-ID: <214193.rc1096157934@nixpkgs.nixlore.dev>
In-Reply-To: <214193.rc1096064024@nixpkgs.nixlore.dev>
References: <214193@nixpkgs.nixlore.dev> <214193.rc1096064024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214193#discussion_r1096157934
X-GitHub-Login: townsend2010
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/multipass/default.nix b/pkgs/tools/virtualization/multipass/default.nix
> @@ -0,0 +1,128 @@
> [...]
> +
> +    substituteInPlace ./src/platform/backends/lxd/lxd_request.h \
> +      --replace "/var/snap/lxd/common/lxd/unix.socket" "/var/lib/lxd/unix.socket"
> +
> +    substituteInPlace ./tests/CMakeLists.txt \
> +      --replace "FetchContent_MakeAvailable(googletest)" ""
> +
> +    cat >> tests/CMakeLists.txt <<'EOF'

As an upstream maintainer of Multipass, we are indeed "living at the head" per [Google's recommendation](https://github.com/google/googletest#live-at-head) and thus need to keep it the way it currently is.

Thanks for this!
