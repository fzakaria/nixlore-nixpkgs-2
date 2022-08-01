From: "WhyNotHugo" <WhyNotHugo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ssm-session-manager-plugin: add "aarch64-linux" support
Date: Mon, 01 Aug 2022 08:42:06 +0000
Message-ID: <183260.rc934281050@nixpkgs.nixlore.dev>
In-Reply-To: <183260.rc934265254@nixpkgs.nixlore.dev>
References: <183260@nixpkgs.nixlore.dev> <183260.rc934265254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183260#discussion_r934281050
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

I can't find any reference to `attr select` in the docs, and grepping `nixpkgs` doesn't yield anything useful.

Can you point me to an example of what you have in mind? I can use that as a reference.
