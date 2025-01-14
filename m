From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Excessively long environment variables in kde plasma
Date: Tue, 14 Jan 2025 15:17:47 +0000
Message-ID: <126590.c2590212995@nixpkgs.nixlore.dev>
In-Reply-To: <126590@nixpkgs.nixlore.dev>
References: <126590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126590#issuecomment-2590212995
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I use this snippet in my bashrc:
```bash
# dedupe XDG_DATA_DIRS
DEDUPE_XDG_DATA_DIRS="$(awk -v RS=: '{ if (!arr[$0]++) { printf("%s%s", !ln++ ? "" : ":", $0) }}' <<<"$XDG_DATA_DIRS")"
export XDG_DATA_DIRS=$DEDUPE_XDG_DATA_DIRS
unset DEDUPE_XDG_DATA_DIRS
```
maybe we can append that to `/etc/set-environment`?

Edit: that won't help much, since the KDE programs append the env variables... We probably need to make this in the mkBinaryWrapper or better combine the files into one directory and use that instead.
