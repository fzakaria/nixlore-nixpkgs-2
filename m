From: "jnsgruk" <jnsgruk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] multipass: init at 1.11.0
Date: Fri, 03 Feb 2023 18:30:57 +0000
Message-ID: <214193.rc1096127565@nixpkgs.nixlore.dev>
In-Reply-To: <214193.rc1096064024@nixpkgs.nixlore.dev>
References: <214193@nixpkgs.nixlore.dev> <214193.rc1096064024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214193#discussion_r1096127565
X-GitHub-Login: jnsgruk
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

It could be, but this is taken care of automatically by `FetchContent_MakeAvailable` in the upstream I believe. That doesn't work here as it relies on fetching `googletest` from the internet - and thus fails in the nix build. This is why originally I was building without the tests - the upstream tests work fine in build environments that can reach the internet.
