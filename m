From: "WhyNotHugo" <WhyNotHugo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ssm-session-manager-plugin: add "aarch64-linux" support
Date: Mon, 01 Aug 2022 08:48:41 +0000
Message-ID: <183260.rc934287416@nixpkgs.nixlore.dev>
In-Reply-To: <183260.rc934265254@nixpkgs.nixlore.dev>
References: <183260@nixpkgs.nixlore.dev> <183260.rc934265254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183260#discussion_r934287416
X-GitHub-Login: WhyNotHugo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/ssm-session-manager-plugin/default.nix b/pkgs/applications/networking/cluster/ssm-session-manager-plugin/default.nix
> @@ -5,9 +5,12 @@ let
>      if stdenv.isDarwin then {
>        url = "https://s3.amazonaws.com/session-manager-downloads/plugin/${ver}/mac/sessionmanager-bundle.zip";
>        sha256 = "0gr6frdn9jvxnkymkcpvgkqw4z2sac9jdf5qj4hzakq1zkfviazf";
> -    } else {
> +    } else if stdenv.isx86_64 then {

Oh, I think [it's this](https://gist.github.com/joepie91/c3c047f3406aea9ec65eebce2ffd449d)?

I'm not sure how to write it for this particular case; there is not one branch per platform. There are four platforms, but three branches, since two share the same binaries.
