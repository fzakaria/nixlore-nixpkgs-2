From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] evolution-ews: fix missing schemas
Date: Fri, 28 Oct 2022 20:22:04 +0000
Message-ID: <190960.rc1008436853@nixpkgs.nixlore.dev>
In-Reply-To: <190960.patch.e09449491576@nixpkgs.nixlore.dev>
References: <190960@nixpkgs.nixlore.dev> <190960.patch.e09449491576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190960#discussion_r1008436853
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/evolution/evolution-ews/default.nix b/pkgs/applications/networking/mailreaders/evolution/evolution-ews/default.nix
> @@ -50,10 +65,26 @@ stdenv.mkDerivation rec {
> [...]
> +          packageName = "evolution-ews";
> +          versionPolicy = "odd-unstable";
> +        };
> +        patch = _experimental-update-script-combinators.copyAttrOutputToFile "evolution-ews.hardcodeGsettingsPatch" ./hardcode-gsettings.patch;
> +      in
> +      _experimental-update-script-combinators.sequence [
> +        updateSource
> +        patch

Please use more specific name like `updateGsettingsPatch` or `updatePatch`.
