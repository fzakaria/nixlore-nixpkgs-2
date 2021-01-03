From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gohufont package collision with spleen
Date: Sun, 03 Jan 2021 13:27:44 +0000
Message-ID: <92534.c753617150@nixpkgs.nixlore.dev>
In-Reply-To: <92534@nixpkgs.nixlore.dev>
References: <92534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/92534#issuecomment-753617150
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm closing because the way you're installing fonts it's not correct.
On NixOS, fonts must be installed by adding them to `fonts.fonts`.
In a nix-shell or non-NixOS, font can be made available to fontconfig-based program like this:
```
FONTCONFIG_FILE = makeFontsConf { fontDirectories = [ /* font here */ ]; };
```
