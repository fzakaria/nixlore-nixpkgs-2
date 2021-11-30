From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add "Lightweight Music Server" application + service
Date: Tue, 30 Nov 2021 22:17:01 +0000
Message-ID: <147408.rc759703377@nixpkgs.nixlore.dev>
In-Reply-To: <147408.rc759611610@nixpkgs.nixlore.dev>
References: <147408@nixpkgs.nixlore.dev> <147408.rc759611610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147408#discussion_r759703377
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/misc/lms/default.nix b/pkgs/servers/misc/lms/default.nix
> @@ -0,0 +1,96 @@
> [...]
> +       }
> +      diff --git a/src/lms/main.cpp b/src/lms/main.cpp
> +      index 98c0cec..b60e26a 100644
> +      --- a/src/lms/main.cpp
> +      +++ b/src/lms/main.cpp
> +      @@ -53,7 +53,7 @@ generateWtConfig(std::string execPath)
> +       	const std::filesystem::path wtConfigPath {Service<IConfig>::get()->getPath("working-dir") / "wt_config.xml"};
> +       	const std::filesystem::path wtLogFilePath {Service<IConfig>::get()->getPath("log-file", "/var/log/lms.log")};

Might be cleaner to write the diff into a file with placeholders for the parts you need to modify and then use sed or something to fix them up at configure time. I think that's what Sandro meant.
