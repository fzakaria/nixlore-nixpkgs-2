From: "leo60228" <leo60228@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] buildGraalvmNativeImage: init
Date: Tue, 23 Nov 2021 15:52:00 +0000
Message-ID: <147136.rc755267140@nixpkgs.nixlore.dev>
In-Reply-To: <147136.patch.a5c0f59bf732@nixpkgs.nixlore.dev>
References: <147136@nixpkgs.nixlore.dev> <147136.patch.a5c0f59bf732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147136#discussion_r755267140
X-GitHub-Login: leo60228
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-graalvm-native-image/default.nix b/pkgs/build-support/build-graalvm-native-image/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +    runHook preInstall
> +
> +    install -Dm755 ${executable} -t $out/bin
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = {

I'm pretty sure this will completely overwrite `args.meta`, not merge with it.
