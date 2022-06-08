From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anime-downloader: init at 5.0.14
Date: Wed, 08 Jun 2022 00:56:46 +0000
Message-ID: <176331.rc891823312@nixpkgs.nixlore.dev>
In-Reply-To: <176331.patch.41b5af8b6595@nixpkgs.nixlore.dev>
References: <176331@nixpkgs.nixlore.dev> <176331.patch.41b5af8b6595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176331#discussion_r891823312
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/anime-downloader/default.nix b/pkgs/applications/video/anime-downloader/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    python3.pkgs.pySmartDL
> +    python3.pkgs.pycryptodome
> +    python3.pkgs.pyqt5
> +    python3.pkgs.requests
> +    python3.pkgs.requests-cache
> +    python3.pkgs.selenium
> +    python3.pkgs.tabulate
> +  ];

An alternative, and more readable way to write this:

```suggestion
  propagatedBuildInputs = [
    aria2
    mpv
    nodejs
  ] ++ (with python3.pkgs; [
    beautifulsoup4
    cfscrape
    click
    coloredlogs
    fuzzywuzzy
    jsbeautifier
    pySmartDL
    pycryptodome
    pyqt5
    requests
    requests-cache
    selenium
    tabulate
  ]);
```
