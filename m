From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mumble,murmur: 1.3.4 -> 1.4.231
Date: Mon, 28 Feb 2022 22:05:14 +0000
Message-ID: <161663.rc816286095@nixpkgs.nixlore.dev>
In-Reply-To: <161663.rc816129395@nixpkgs.nixlore.dev>
References: <161663@nixpkgs.nixlore.dev> <161663.rc816129395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161663#discussion_r816286095
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mumble/default.nix b/pkgs/applications/networking/mumble/default.nix
> @@ -72,66 +49,63 @@ let
> [...]
>  
>      # Needs submodules
>      src = fetchFromGitHub {
>        owner = "mumble-voip";
>        repo = "mumble";
> -      rev = version;
> -      sha256 = "sha256-njovShQpW0JNeeE8VugdmGzDk3fKG8/fcJoBgdyTZug=";
> +      rev = "9e0e274d6a9d8a9919267e747d05d0500d150560";

I interpreted your earlier comment https://github.com/NixOS/nixpkgs/pull/161663#discussion_r814995030 to mean that you chose 9e0e274d6a9d8a9919267e747d05d0500d150560 because it corresponds to the build number 231 in the CI. But from this comment it seems that this was just a coincidence that the commit you picked actually lines up with the unstable 231 release.

In any case, no matter we got here, the commit does line up with CI build number 231, which I also expect to be used for future (unstable, but also stable) release numbers. So at least while we use an unstable release, this code here should have a comment explaining this relation. Something along the lines of

```
# Revision for the unstable release number, see https://mumble.info/build-number.json
# For stable releases use the corresponding git tag instead
rev = "9e0e274d6a9d8a9919267e747d05d0500d150560";
```
