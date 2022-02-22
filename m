From: "Leixb" <Leixb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rustdesk: init at 1.1.8
Date: Tue, 22 Feb 2022 20:55:18 +0000
Message-ID: <160782.rc812349511@nixpkgs.nixlore.dev>
In-Reply-To: <160782.rc812103485@nixpkgs.nixlore.dev>
References: <160782@nixpkgs.nixlore.dev> <160782.rc812103485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160782#discussion_r812349511
X-GitHub-Login: Leixb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libsciter/default.nix b/pkgs/development/libraries/libsciter/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "libsciter";
> +  version = "4.4.8.23-bis";
> +
> +  src = fetchurl {
> +    url = "https://github.com/c-smile/sciter-sdk/raw/9f1724a45f5a53c4d513b02ed01cdbdab08fa0e5/bin.lnx/x64/libsciter-gtk.so";

> Since we're using this commit instead of a stable release, `version` should be in the `unstable-<date>` format i think

The repository is only used to host binaries for each release, each new commit title states the version like so:
![image](https://user-images.githubusercontent.com/17183803/155205082-39262864-5a8b-43a6-bb7d-94213b592ed3.png)

I think it is fair to treat the commit titles as version tags, but if you think it's better setting it as unstable, i will change it.
(The commits with the same version title are due to the owner uploading the Linux and Windows version separately)
