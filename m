From: "yboettcher" <yboettcher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package Request: CEMU
Date: Mon, 12 Sep 2022 11:54:20 +0000
Message-ID: <188187.c1243628468@nixpkgs.nixlore.dev>
In-Reply-To: <188187@nixpkgs.nixlore.dev>
References: <188187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/188187#issuecomment-1243628468
X-GitHub-Login: yboettcher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@leiserfg I think this data needs to persist. The very first thing Cemu does on startup is ask where to save stuff/look for games.
Also apparently cemu creates the directory if it does not exist, so there is no need for the --run part.
Sadly, wrapProgram puts the variables into single quotes which prevents expansion of the variables (or ~ for that matter). Apparently, ~ doesn't even get expanded in zsh when put into double quotes. Feel free to correct me on this quoting stuff though, not an expert on this.
What works however is putting the NIX_REDIRECTS variable in double quotes and using ${HOME}. For that just ran a sed command on the resulting wrapped script to replace single with double quotes on that line. I tried using some grep to get the line number programmatically, but the variable substitution didn't work how I wanted it to, so I just hardcoded line 3 for now.

```
wrapProgram $out/bin/Cemu_release \
  --set LD_PRELOAD "${pkgs.libredirect}/lib/libredirect.so" \
  --set NIX_REDIRECTS $out=$\{HOME}/.config/cemu

# LINE=$(cat $out/bin/Cemu_release -n | grep NIX_REDIRECTS | grep -oP "^\s+\d" | tr -d '[:space:]')

sed -i "3s/\x27/\x22/g" $out/bin/Cemu_release
```

This gives me a cemu which starts up, creates ${HOME}/.config/cemu and lets me configure it and load a game. But... apparently it forgets the configuration on every run. Every time I start it, I have to tell it again, where it shall save/load stuff.
