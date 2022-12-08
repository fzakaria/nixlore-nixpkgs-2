From: "ken-matsui" <ken-matsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] poac: init at 0.4.1
Date: Thu, 08 Dec 2022 21:16:55 +0000
Message-ID: <178258.rc1043834431@nixpkgs.nixlore.dev>
In-Reply-To: <178258.rc1041747196@nixpkgs.nixlore.dev>
References: <178258@nixpkgs.nixlore.dev> <178258.rc1041747196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178258#discussion_r1043834431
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

I see. `ninja` is the only library that is static-linked. All other libraries are header-only, so no link occurs.

Therefore, if I understand what you mean correctly, only `ninja` fits the bad practice you shared.

That being said, the new version of `ninja` has been released, so I think I can replace it.

> But this is not my concern, indeed. Do as you was doing before.

So do I not need to create nixpkgs of them? I thought vendoring meant the use of `fetchFromGitHub`, but it seems not.

EDIT:

I replaced `ninja` with the nixpkg one, so if this works, there's no static link with libraries provided by `fetchFromGitHub`.
