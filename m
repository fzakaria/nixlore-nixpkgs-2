From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] team-for-linux: 1.3.2 -> 1.3.8
Date: Thu, 24 Aug 2023 11:24:19 +0000
Message-ID: <251137.rc1304182127@nixpkgs.nixlore.dev>
In-Reply-To: <251137.patch.126992bb33f9@nixpkgs.nixlore.dev>
References: <251137@nixpkgs.nixlore.dev> <251137.patch.126992bb33f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251137#discussion_r1304182127
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/teams-for-linux/default.nix b/pkgs/applications/networking/instant-messengers/teams-for-linux/default.nix
> @@ -81,6 +81,11 @@ stdenv.mkDerivation (finalAttrs: {
>      runHook postInstall
>    '';
>  
> +  doInstallCheck = true;
> +  installCheckPhase = ''
> +    $out/bin/teams-for-linux --version | grep -F "${version}" >/dev/null
> +  '';
> +

Should we just use `testers.testVersion` instead if we really want to add this?

```suggestion
  passthru.tests.version = testers.testVersion { package = teams-for-linux; };

```
