From: "Eliot00" <Eliot00@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lapce: init at 0.0.10
Date: Mon, 14 Mar 2022 12:25:55 +0000
Message-ID: <162984.rc825891743@nixpkgs.nixlore.dev>
In-Reply-To: <162984.rc825496160@nixpkgs.nixlore.dev>
References: <162984@nixpkgs.nixlore.dev> <162984.rc825496160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162984#discussion_r825891743
X-GitHub-Login: Eliot00
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/lapce/default.nix b/pkgs/applications/editors/lapce/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +  cargoSha256 = "BwB3KgmI5XnZ5uHv6f+kGKBzpyxPWcoKvF7qw90eorI=";
> +
> +  nativeBuildInputs = [
> +    cmake
> +    pkg-config
> +    python3Full
> +    perl
> +    autoPatchelfHook

And，some dependencies(rust crates) need `perl` and `python3`. Like this:

https://github.com/alexcrichton/openssl-src-rs/blob/8a3f62066fb5d5243bd951faf4a6ad79501d03eb/src/lib.rs#L133
