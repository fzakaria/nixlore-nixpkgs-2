From: "suhr" <suhr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ngn-k: unstable-2021-08-30 -> unstable-2021-12-17
Date: Sat, 18 Dec 2021 17:47:04 +0000
Message-ID: <151118.rc771848715@nixpkgs.nixlore.dev>
In-Reply-To: <151118.rc771845080@nixpkgs.nixlore.dev>
References: <151118@nixpkgs.nixlore.dev> <151118.rc771845080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151118#discussion_r771848715
X-GitHub-Login: suhr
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

`k` does not link against `libk.so`.
