From: "knuton" <knuton@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.weasyprint: fix fontconfig error on darwin
Date: Sat, 09 Sep 2023 10:08:14 +0000
Message-ID: <207348.c1712475028@nixpkgs.nixlore.dev>
In-Reply-To: <207348@nixpkgs.nixlore.dev>
References: <207348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207348#issuecomment-1712475028
X-GitHub-Login: knuton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wegank Fixing by use of a fixed env variable in the wrapper seems to have the downside that we can no longer override `FONTCONFIG_FILE` locally when running `weasyprint`. This means that we need to specialize a new derivation for `weasyprint` each time we want to call if with a different font config.

Is this intended?

I am not particularly familiar with weasyprint or `makeWrapper`, so I might also just be missing something.
