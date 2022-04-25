From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/zookeeper: Take the same JRE we build zookeeper with by default
Date: Mon, 25 Apr 2022 14:48:21 +0000
Message-ID: <169310.rc857714975@nixpkgs.nixlore.dev>
In-Reply-To: <169310.patch.3e5e584c1f75@nixpkgs.nixlore.dev>
References: <169310@nixpkgs.nixlore.dev> <169310.patch.3e5e584c1f75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169310#discussion_r857714975
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2205.section.md b/nixos/doc/manual/release-notes/rl-2205.section.md
> @@ -518,6 +518,10 @@ In addition to numerous new and upgraded packages, this release has the followin
>    you should change the package you refer to. If you don't need them update your
>    commands from `otelcontribcol` to `otelcorecol` and enjoy a 7x smaller binary.
>  
> +- `services.zookeeper` has a new option `jre` for specifying the JRE to start
> +  zookeeper with. It defaults to the JRE built with `pkgs.zookeeper` instead of
> +  `pkgs.jre`.

```suggestion
  zookeeper with. It defaults to the JRE that `pkgs.zookeeper` was wrapped with, instead of
  `pkgs.jre`. This changes the JRE to `pkgs.jdk11_headless` by default.
```

Building with a JRE is not really an option (no compiler) so that seemed a little weird, hence "wrapped".

It's also odd that the NixOS service can't use a script that performs the wrapping, like the scripts in zookeeper's `bin`.
