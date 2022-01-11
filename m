From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notmuch: 0.34.2 -> 0.34.3
Date: Tue, 11 Jan 2022 17:32:43 +0000
Message-ID: <154309.rc782378541@nixpkgs.nixlore.dev>
In-Reply-To: <154309.patch.bc99971c843d@nixpkgs.nixlore.dev>
References: <154309@nixpkgs.nixlore.dev> <154309.patch.bc99971c843d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154309#discussion_r782378541
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/notmuch/default.nix b/pkgs/applications/networking/mailreaders/notmuch/default.nix
> @@ -71,7 +71,8 @@ stdenv.mkDerivation rec {
>      ln -s ${test-database} test/test-databases/database-v1.tar.xz
>    '';
>  
> -  doCheck = !stdenv.hostPlatform.isDarwin && (lib.versionAtLeast gmime.version "3.0.3");
> +  # Encryption tests seem to fail, and also due to unfound `.notmuch` database
> +  doCheck = false;

With https://github.com/NixOS/nixpkgs/pull/154547 merged and the tests now not being broken anymore, can we put the `doCheck` back to how it was before? I manually set it to true, and verified the tests now work again.
