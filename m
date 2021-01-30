From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] limesurvey: mark as insecure
Date: Sat, 30 Jan 2021 10:00:16 +0000
Message-ID: <111218.rc567226057@nixpkgs.nixlore.dev>
In-Reply-To: <111218.rc567224853@nixpkgs.nixlore.dev>
References: <111218@nixpkgs.nixlore.dev> <111218.rc567224853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111218#discussion_r567226057
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/limesurvey/default.nix b/pkgs/servers/limesurvey/default.nix
> @@ -37,5 +37,9 @@ stdenv.mkDerivation rec {
>      homepage = "https://www.limesurvey.org";
>      maintainers = with maintainers; [offline];
>      platforms = with platforms; unix;
> +    knownVulnerabilities = [
> +      "CVE-2020-11455"
> +      "CVE-2020-11456"

We could write
```
knownVulnerabilities = [
  "Unauthorized access to statistics of a survey with certain permission configurations"
  "Persistent XSS in browse response"
];
```
I got this info from https://github.com/LimeSurvey/LimeSurvey/blob/3.x-LTS/docs/release_notes.txt.
