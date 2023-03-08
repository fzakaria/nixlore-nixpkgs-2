From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruby_3_1,ruby_3_0,ruby_2_7: allow enabling dtrace support on linux
Date: Wed, 08 Mar 2023 05:58:53 +0000
Message-ID: <220103.rc1129007058@nixpkgs.nixlore.dev>
In-Reply-To: <220103.patch.c1a2a95aacd4@nixpkgs.nixlore.dev>
References: <220103@nixpkgs.nixlore.dev> <220103.patch.c1a2a95aacd4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220103#discussion_r1129007058
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/ruby/default.nix b/pkgs/development/interpreters/ruby/default.nix
> @@ -34,6 +35,7 @@ let
>        , libyaml, yamlSupport ? true
>        , libffi, fiddleSupport ? true
>        , jemalloc, jemallocSupport ? false
> +      , linuxPackages, systemtap ? linuxPackages.systemtap, libsystemtap, dtraceSupport ? false

`systemtap` in theory depends on the kernel version. In practice it (currently) doesn't for the `dtrace` utility.
This may get less messy in the future.

I thought `systemtap` overrideable attribute will be easier to understand / provide a substitute for.
