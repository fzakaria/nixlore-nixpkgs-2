From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-branchless: 0.3.2 -> 0.3.6
Date: Tue, 19 Oct 2021 13:09:56 +0000
Message-ID: <141787.rc731848415@nixpkgs.nixlore.dev>
In-Reply-To: <141787.patch.39b8cfebeda1@nixpkgs.nixlore.dev>
References: <141787@nixpkgs.nixlore.dev> <141787.patch.39b8cfebeda1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141787#discussion_r731848415
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/git-branchless/default.nix b/pkgs/applications/version-management/git-and-tools/git-branchless/default.nix
> @@ -13,29 +15,22 @@
> [...]
> -  '';
> +  nativeBuildInputs = [ pkg-config ];
>  
>    buildInputs = [
>      ncurses
> +    openssl
>      sqlite
>    ] ++ lib.optionals (stdenv.isDarwin) [

```suggestion
  ] ++ lib.optionals stdenv.isDarwin [
```
