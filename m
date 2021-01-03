From: "borkdude" <borkdude@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] graalvm-ce-20.2.0 -> 20.3.0 + darwin support.
Date: Sun, 03 Jan 2021 10:12:43 +0000
Message-ID: <105815.rc550985221@nixpkgs.nixlore.dev>
In-Reply-To: <105815.rc550913490@nixpkgs.nixlore.dev>
References: <105815@nixpkgs.nixlore.dev> <105815.rc550913490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105815#discussion_r550985221
X-GitHub-Login: borkdude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/clojure/babashka.nix b/pkgs/development/interpreters/clojure/babashka.nix
> @@ -31,7 +31,6 @@ stdenv.mkDerivation rec {
>        "-H:IncludeResources=BABASHKA_VERSION" \
>        "-H:IncludeResources=SCI_VERSION" \
>        -H:ReflectionConfigurationFiles=${reflectionJson} \
> -      --initialize-at-run-time=java.lang.Math\$RandomNumberGeneratorHolder \

I can explain. This workaround was needed before because something in the java.lang.Math class was initialized at compile time, preventing true randomness. You would get the same random number over and over. This flag used to fixed it. But now this fix is built into graalvm 20.3.0 so the workaround must not be used anymore (due to how the fixed it, not sure about the details, but I think it results into a conflicting config).
