From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pianotrans: init at 1.0
Date: Fri, 11 Mar 2022 13:23:56 +0000
Message-ID: <163568.rc824708669@nixpkgs.nixlore.dev>
In-Reply-To: <163568@nixpkgs.nixlore.dev>
References: <163568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163568#discussion_r824708669
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pianotrans/default.nix b/pkgs/development/python-modules/pianotrans/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  # Project has no tests
> +  doCheck = false;
> +
> +  makeWrapperArgs =
> +    let
> +      packagesToBinPath = [ ffmpeg ];
> +    in
> +    [ ''--prefix PATH : "${lib.makeBinPath packagesToBinPath}"'' ];

```suggestion
  makeWrapperArgs = [
    ''--prefix PATH : "${lib.makeBinPath [ ffmpeg ]}"''
  ];
```
