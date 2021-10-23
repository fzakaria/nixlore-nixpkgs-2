From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Quickemu: Init at 2.2.6
Date: Sat, 23 Oct 2021 15:12:54 +0000
Message-ID: <142371.rc734980800@nixpkgs.nixlore.dev>
In-Reply-To: <142371.patch.3efb07b9cca5@nixpkgs.nixlore.dev>
References: <142371@nixpkgs.nixlore.dev> <142371.patch.3efb07b9cca5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142371#discussion_r734980800
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/quickemu/default.nix b/pkgs/development/quickemu/default.nix
> @@ -0,0 +1,75 @@
> [...]
> +    runHook postInstall
> +
> +  '';
> +
> +  meta = with lib; {
> +    description = "Quickly create and run optimised Windows, macOS and Linux desktop virtual machines";
> +    homepage = "https://github.com/wimpysworld/quickemu";
> +    license = licenses.mit;

You're missing `platforms`. I think `platforms = platforms.all` should do, since quickemu it's just a shell script.
