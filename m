From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gohufont package collision with spleen
Date: Tue, 07 Jul 2020 06:57:44 +0000
Message-ID: <92534.c654641270@nixpkgs.nixlore.dev>
In-Reply-To: <92534@nixpkgs.nixlore.dev>
References: <92534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/92534#issuecomment-654641270
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would expect this to happen with any font: the fonts.dir and fonts.scale files contain metadata used by X to load the fonts and are present in any font package.

On NixOS fonts should go into the `fonts.fonts` options, which is a list of paths used by fontconfig to build its cache, not `environment.systemPackages` or similar options. If you're not using NixOS, I'm not sure what's the best way to install fonts.
