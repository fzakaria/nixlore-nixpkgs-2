From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nushell: 0.44.0 -> 0.60.0
Date: Sun, 27 Mar 2022 03:45:32 +0000
Message-ID: <165473.rc835845086@nixpkgs.nixlore.dev>
In-Reply-To: <165473.patch.d2cd6e29575e@nixpkgs.nixlore.dev>
References: <165473@nixpkgs.nixlore.dev> <165473.patch.d2cd6e29575e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165473#discussion_r835845086
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/nushell/default.nix b/pkgs/shells/nushell/default.nix
> @@ -1,3 +1,9 @@
> +with import <nixpkgs> {
> +  overlays = [
> +    (import (fetchTarball "https://github.com/oxalica/rust-overlay/archive/master.tar.gz"))
> +  ];
> +};

This would break Nixpkgs in pure evaluation mode, due to using `<nixpkgs>` which uses the `NIX_PATH` environment variable and using `fetchTarball` without a hash (thus it is not locked to a specific file).

If you really wanted to do this, you could replace `<nixpkgs>` with `pkgs.path` and `fetchTarball` with `fetchFromGitHub`. It would also be better to change:
```nix
with import <nixpkgs> {
  overlays = [ (...) ];
}
```
to:
```nix
with pkgs.extend {
  (...)
}
```
