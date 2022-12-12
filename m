From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] poac: init at 0.4.1
Date: Mon, 12 Dec 2022 16:01:28 +0000
Message-ID: <178258.rc1046021157@nixpkgs.nixlore.dev>
In-Reply-To: <178258.rc1041747196@nixpkgs.nixlore.dev>
References: <178258@nixpkgs.nixlore.dev> <178258.rc1041747196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178258#discussion_r1046021157
X-GitHub-Login: AndersonTorres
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

> So do I not need to create nixpkgs of them? I thought vendoring meant the use of fetchFromGitHub, but it seems not.

The term is confusing, indeed. Forget it for now.

As I have noticed, the projects you are downloading via `fetch...` are independent, and some of them are not in Nixpkgs yet. So, as a side issue, it is desirable to include them in Nixpkgs later in the future.

On the other hand, you are using them as source files, not as prebuilt `binaryNativeCode`. This is not so much a problem for Nixpkgs side, because Nixpkgs infrastructure merely downloads and provides them.

This is more of a problem for the upstream maintainers of poac itself. However I am not a developer of poac, it is not my duty to tell them how they should develop their project.
