From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rofimoji: init at 4.3.0, wtype: init at 2020-09-14
Date: Sun, 27 Sep 2020 22:21:23 +0000
Message-ID: <98972.rc495623141@nixpkgs.nixlore.dev>
In-Reply-To: <98972.patch.2870231e0855@nixpkgs.nixlore.dev>
References: <98972@nixpkgs.nixlore.dev> <98972.patch.2870231e0855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98972#discussion_r495623141
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/rofimoji/default.nix b/pkgs/applications/misc/rofimoji/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    owner = "fdw";
> +    repo = "rofimoji";
> +    rev = version;
> +    sha256 = "08ayndpifr04njpijc5n5ii5nvibfpab39p6ngyyj0pb43792a8j";
> +  };
> +
> +  propagatedBuildInputs = with lib; [ ConfigArgParse pyxdg rofi ]
> +    ++ ifEnable waylandSupport [ wl-clipboard wtype ]

```suggestion
    ++ optionals waylandSupport [ wl-clipboard wtype ]
```

this is `lib/deprecated.nix` and it's rarely used
(optionals does basically the same thing)

Same for below this
