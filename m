From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant: relax dependencies
Date: Sat, 27 Nov 2021 23:40:43 +0000
Message-ID: <147483.rc757822315@nixpkgs.nixlore.dev>
In-Reply-To: <147483.patch.670599a05aa7@nixpkgs.nixlore.dev>
References: <147483@nixpkgs.nixlore.dev> <147483.patch.670599a05aa7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147483#discussion_r757822315
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
> @@ -179,10 +179,13 @@ in with py.pkgs; buildPythonApplication rec {
>  
>    postPatch = ''
>      substituteInPlace setup.py \
> +      --replace "async_timeout==3.0.1" "async_timeout" \

Looks very similar to my fix: https://github.com/Mic92/nixpkgs/commit/4bc1481d6d7bc9caa726f0c2bcc3978c95646f56
