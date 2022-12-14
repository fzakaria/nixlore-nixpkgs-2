From: "ken-matsui" <ken-matsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] poac: init at 0.4.1
Date: Wed, 14 Dec 2022 05:44:33 +0000
Message-ID: <178258.rc1048037510@nixpkgs.nixlore.dev>
In-Reply-To: <178258.rc1041747196@nixpkgs.nixlore.dev>
References: <178258@nixpkgs.nixlore.dev> <178258.rc1041747196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178258#discussion_r1048037510
X-GitHub-Login: ken-matsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/poac/default.nix b/pkgs/development/tools/poac/default.nix
> @@ -0,0 +1,129 @@
> [...]
> +  mitamaCppResult = fetchFromGitHub {
> +    owner = "LoliGothick";
> +    repo = "mitama-cpp-result";
> +    rev = "v9.3.0";
> +    sha256 = "sha256-CWYVPpmPIZZTsqXKh+Ft3SlQ4C9yjUof1mJ8Acn5kmM=";
> +  };
> +
> +  ninja = fetchFromGitHub {

@AndersonTorres 

I'm a core maintainer of Poac, and I actually don't care the `binaryNativeCode` and other things for now. I'll have to work on simplifying the treatment of libraries. I'd like to link Poac with libraries dynamically but not all libraries do provide linkable libraries. For example, Ninja is not intended to be used as a library so it doesn't have public headers and libraries. That's why we need to build it from the source. While Poac depends on many libraries, it's hard to make them ideal. That is the problem with C++ in that each library has various ways of providing itself. With Rust, that should not be a problem thanks to their ecosystem and Cargo. Thus, in terms of development priorities, I will be solving this problem in the distant future, not by doing it now.

Do you have any other concerns you cannot still accept this PR?
