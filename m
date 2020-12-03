From: "vzctl" <vzctl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Rework androidenv package list generation
Date: Thu, 03 Dec 2020 03:15:03 +0000
Message-ID: <89775.c737637869@nixpkgs.nixlore.dev>
In-Reply-To: <89775@nixpkgs.nixlore.dev>
References: <89775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89775#issuecomment-737637869
X-GitHub-Login: vzctl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here you go: https://gist.github.com/vzctl/9a071ab8e9fc71d384696e8c5a330d47

What works:
* nix develop + flutter build apk / vscode development on mobile
* emulator + system image building (needs openjdk8 for both avdmanager and emulator itself)

Could not get avd creation work using android-studio though.

I could not build my app in a sandbox (even the web version) because flutter tries to fetch some material fonts from the internet with any command. I modied pub2nix to work with flutter but I did not have time to get to the bottom of the fonts problem - it is not related to the pub package management.
