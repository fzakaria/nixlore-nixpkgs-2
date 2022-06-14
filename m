From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anime-downloader: init at 5.0.14
Date: Tue, 14 Jun 2022 18:50:46 +0000
Message-ID: <176331.rc897214933@nixpkgs.nixlore.dev>
In-Reply-To: <176331.rc895088445@nixpkgs.nixlore.dev>
References: <176331@nixpkgs.nixlore.dev> <176331.rc895088445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176331#discussion_r897214933
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/anime-downloader/default.nix b/pkgs/applications/video/anime-downloader/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "anime-dl";
> +    repo = "anime-downloader";
> +    rev = version;
> +    sha256 = "sha256-Uk2mtsSrb8fCD9JCFzvLBzMEB7ViVDrKPSOKy9ALJ6o=";
> +  };
> +
> +  propagatedBuildInputs = [

Sorry for taking that long to reply. I left those as they are "runtime dependencies":
- **aria2** - used for the downloading
- **mpv** - used for watching
- **nodejs** - **cfscrape** and **selenium**  (both needed for downloading to work too) depends on it

As for the packages (**click**; **coloredlogs**; **tabulate**; **beautifulsoup4**; **requests-cache**; **fuzzywuzzy**; **pyqt5**;) I got the following error running `result/bin/anime` if I use those packages on buildInputs:
```sh
ModuleNotFoundError: No module named '<package-name>'
```
