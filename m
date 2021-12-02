From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add "Lightweight Music Server" application + service
Date: Thu, 02 Dec 2021 16:44:58 +0000
Message-ID: <147408.rc761278972@nixpkgs.nixlore.dev>
In-Reply-To: <147408.patch.be6076c8bcee@nixpkgs.nixlore.dev>
References: <147408@nixpkgs.nixlore.dev> <147408.patch.be6076c8bcee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147408#discussion_r761278972
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/misc/lms/default.nix b/pkgs/servers/misc/lms/default.nix
> @@ -0,0 +1,96 @@
> [...]
> +      --- a/src/lms/main.cpp
> +      +++ b/src/lms/main.cpp
> +      @@ -53,7 +53,7 @@ generateWtConfig(std::string execPath)
> +       	const std::filesystem::path wtConfigPath {Service<IConfig>::get()->getPath("working-dir") / "wt_config.xml"};
> +       	const std::filesystem::path wtLogFilePath {Service<IConfig>::get()->getPath("log-file", "/var/log/lms.log")};
> +       	const std::filesystem::path wtAccessLogFilePath {Service<IConfig>::get()->getPath("access-log-file", "/var/log/lms.access.log")};
> +      -	const std::filesystem::path wtResourcesPath {Service<IConfig>::get()->getPath("wt-resources", "/usr/share/Wt/resources")};
> +      +	const std::filesystem::path wtResourcesPath {Service<IConfig>::get()->getPath("wt-resources", "${wt-lms}/share/Wt/resources")};

Is everyone opposed to:
```nix
postPatch = ''
  substituteInPlace src/lms/main.cpp \
    --replace "/usr/share/Wt/resources" "${wt-lms}/share/Wt/resources" \
    --replace "/usr/bin/ffmpeg" "${ffmpeg_4.bin}/bin/ffmpeg"
'';
```
?
