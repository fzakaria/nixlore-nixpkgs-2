From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mumble,murmur: 1.3.4 -> 1.4.231
Date: Mon, 28 Feb 2022 23:07:54 +0000
Message-ID: <161663.rc816320709@nixpkgs.nixlore.dev>
In-Reply-To: <161663.rc816129395@nixpkgs.nixlore.dev>
References: <161663@nixpkgs.nixlore.dev> <161663.rc816129395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161663#discussion_r816320709
X-GitHub-Login: felixsinger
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

> I interpreted your earlier comment [#161663 (comment)](https://github.com/NixOS/nixpkgs/pull/161663#discussion_r814995030) to mean that you chose 9e0e274d6a9d8a9919267e747d05d0500d150560 because it corresponds to the build number 231 in the CI. But from this comment it seems that this was just a coincidence that the commit you picked actually lines up with the unstable 231 release.

What I wrote in this comment still applies. A build number points to a specific commit (e.g. 231 --> 9e0e274) and if the developers decide a specific build number is stable, then they create a new release on their website.

I wondered how to include these changes without creating lots of mess. I didn't want to use 1.4.230 as version number and also use the commit 9e0e274, because the version doesn't correspond to that commit and thus this is misleading.

it isn't a coincidence that I used this specific commit or that the build number points to it. One of the Mumble developers kindly created a new build number for me, as I mentioned in the comment you linked. As you can see in the commit history, I also backported various patches in the last weeks https://github.com/mumble-voip/mumble/commits/1.4.x. So this was intended.

> In any case, no matter we got here, the commit does line up with CI build number 231, which I also expect to be used for future (unstable, but also stable) release numbers. So at least while we use an unstable release, this code here should have a comment explaining this relation. Something along the lines of
> 
> ```
> # Revision for the unstable release number, see https://mumble.info/build-number.json
> # For stable releases use the corresponding git tag instead
> rev = "9e0e274d6a9d8a9919267e747d05d0500d150560";
> ```

Agree, let's add this. I can do that in my other PR #140147.
