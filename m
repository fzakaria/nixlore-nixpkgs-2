From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notepad-next: init at 0.5.1
Date: Mon, 09 May 2022 18:32:43 +0000
Message-ID: <169039.rc868306706@nixpkgs.nixlore.dev>
In-Reply-To: <169039.rc867500619@nixpkgs.nixlore.dev>
References: <169039@nixpkgs.nixlore.dev> <169039.rc867500619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169039#discussion_r868306706
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/notepad-next/default.nix b/pkgs/applications/editors/notepad-next/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  version = "0.5.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "dail8859";
> +    repo = "NotepadNext";
> +    rev = "v${version}";
> +    sha256 = "sha256-J7Ngt6YtAAZsza2lN0d1lX3T8gNJHp60sCwwaLMGBHQ=";
> +    fetchSubmodules = true;

I do not think this is currently possible, glancing at the code. And yeah, this will be a bit more work upstream so issue should be fine for now.

I am not really familiar with qmake but generally, there would be an option to enable using external dependencies ([example for CMake based project](https://github.com/NixOS/nixpkgs/pull/171934/files#diff-afc2a5b63cab6314c97002777c79efe92ad10559b2c482b95ecfff0aa574bf5eR161)), which when enabled, would find the dependencies using pkg-config instead of building them locally.

To support this, here are Debian guidelines for projects concerning this: https://wiki.debian.org/UpstreamGuide#No_inclusion_of_third_party_code
