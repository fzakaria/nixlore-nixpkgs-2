From: "sbruder" <sbruder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add Vosk offline speech recognition service
Date: Fri, 16 Sep 2022 12:20:01 +0000
Message-ID: <186917.rc972964133@nixpkgs.nixlore.dev>
In-Reply-To: <186917.rc972952502@nixpkgs.nixlore.dev>
References: <186917@nixpkgs.nixlore.dev> <186917.rc972952502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186917#discussion_r972964133
X-GitHub-Login: sbruder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/vosk/default.nix b/pkgs/development/python-modules/vosk/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  '';
> +
> +  propagatedBuildInputs = [
> +    requests
> +    srt
> +    tqdm
> +    websockets
> +  ];

Hmm, that’s weird. I guess it gets implicitly propagated from requests → brotlicffi → cffi. I now added cffi as an explicit dependency to make it clearer that it is a direct dependency of the vosk python module.
