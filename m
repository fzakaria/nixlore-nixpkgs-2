From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/43] treewide: start marking packages broken
Date: Sun, 22 May 2022 21:08:55 +0000
Message-ID: <173671.rc878926023@nixpkgs.nixlore.dev>
In-Reply-To: <173671.rc878859334@nixpkgs.nixlore.dev>
References: <173671@nixpkgs.nixlore.dev> <173671.rc878859334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173671#discussion_r878926023
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/bitcoin-classic/default.nix b/pkgs/applications/blockchains/bitcoin-classic/default.nix
> @@ -70,7 +70,10 @@ stdenv.mkDerivation rec {
>      homepage = "https://bitcoinclassic.com/";
>      maintainers = with maintainers; [ jefdaj ];
>      license = licenses.mit;
> -    broken = stdenv.isDarwin;
> +    # x86_64-linux:
> +    # dbwrapper.h:26:49: error: ISO C++17 does not allow dynamic exception specifications
> +    #   void HandleError(const leveldb::Status& status) throw(dbwrapper_error);
> +    broken = stdenv.isDarwin || (stdenv.isLinux && stdenv.isx86_64);

Dropped, thanks!
