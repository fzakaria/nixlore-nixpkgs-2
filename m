From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ngn-k: unstable-2021-08-30 -> unstable-2021-12-17
Date: Sat, 18 Dec 2021 17:08:23 +0000
Message-ID: <151118.rc771845080@nixpkgs.nixlore.dev>
In-Reply-To: <151118.patch.4c79e95776e1@nixpkgs.nixlore.dev>
References: <151118@nixpkgs.nixlore.dev> <151118.patch.4c79e95776e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151118#discussion_r771845080
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/ngn-k/default.nix b/pkgs/development/interpreters/ngn-k/default.nix
> @@ -31,21 +31,25 @@ useStdenv.mkDerivation {
> [...]
>    checkTarget = "t";
>    inherit doCheck;
>  
>    installPhase = ''
>      runHook preInstall
>      install -Dm755 k "$out/bin/k"
>      install -Dm755 repl.k "$out/bin/k-repl"
> +    install -Dm755 libk.so "$out/lib/libk.so"

Does `k` link dynamically against `libk.so` or is it statically linked? If the latter is the case we should install it to a separate `lib` output.
