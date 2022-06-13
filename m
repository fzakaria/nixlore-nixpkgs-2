From: "kilianar" <kilianar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wl-clipboard: 2.0.0 -> 2.1.0
Date: Mon, 13 Jun 2022 20:54:50 +0000
Message-ID: <177373.c1154429867@nixpkgs.nixlore.dev>
In-Reply-To: <177373@nixpkgs.nixlore.dev>
References: <177373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177373#issuecomment-1154429867
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The completions for zsh seem to work already and don't need a flag to be set. I just realized that the fish completions were written to the subfolder `$out/share/fish/vendor_completions.d` without `$out` being substituted, so I changed the flags to
```
  mesonFlags = [
    "-Dfishcompletiondir=share/fish/vendor_completions.d"
  ];
```
