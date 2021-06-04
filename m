From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] home-assistant: 2021.5.5 -> 2021.6.3
Date: Fri, 04 Jun 2021 11:43:54 +0000
Message-ID: <125445.rc645506235@nixpkgs.nixlore.dev>
In-Reply-To: <125445.rc645395277@nixpkgs.nixlore.dev>
References: <125445@nixpkgs.nixlore.dev> <125445.rc645395277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125445#discussion_r645506235
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
> @@ -725,6 +761,9 @@ in with py.pkgs; buildPythonApplication rec {
>      # put ping binary into PATH, e.g. for wake_on_lan tests
>      export PATH=${inetutils}/bin:$PATH
>  
> +    # set up zoneinfo data for backports-zoneinfo in pvpc_hourly_pricing tests
> +    export PYTHONTZPATH="${tzdata}/share/zoneinfo"

I somewhat expect #125599 to fix that, but also home-assistant is far from supporting python 3.10, so I think that hardly matters today. I hope we can migrate to python3.9 during this release cycle.
