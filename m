From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] JabRef: build from source
Date: Sat, 12 Mar 2022 02:26:23 +0000
Message-ID: <162593.rc825231223@nixpkgs.nixlore.dev>
In-Reply-To: <162593.rc818938973@nixpkgs.nixlore.dev>
References: <162593@nixpkgs.nixlore.dev> <162593.rc818938973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162593#discussion_r825231223
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/jabref/default.nix b/pkgs/applications/office/jabref/default.nix
> @@ -106,7 +106,7 @@ stdenv.mkDerivation rec {
>      unzip $out/lib/javafx-web-17.0.1-linux.jar libjfxwebkit.so -d $out/lib/
>  
>      wrapProgram $out/bin/JabRef \
> -      --prefix PATH : ${lib.makeBinPath [ xdg_utils ]} \
> +      --prefix PATH : ${lib.makeBinPath ([] ++ lib.optionals stdenv.isLinux [ xdg_utils ])} \

> maybe make deps a function to generate one deps-derivation per platform (by mapping it over a list of platform-hash-tuples)

I'll add hashes per platform. Thanks!

> so there seems to be some impurity ..

What should I do in such a case...
