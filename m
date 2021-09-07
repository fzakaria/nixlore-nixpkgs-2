From: "suhr" <suhr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: iosevka-bin does not allow to install the term variant
Date: Tue, 07 Sep 2021 19:56:57 +0000
Message-ID: <132562.c914583888@nixpkgs.nixlore.dev>
In-Reply-To: <132562@nixpkgs.nixlore.dev>
References: <132562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132562#issuecomment-914583888
X-GitHub-Login: suhr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The reason why this does not work is because in https://github.com/NixOS/nixpkgs/blob/master/pkgs/data/fonts/iosevka/bin.nix#L6, `"iosevka"` is appended to the variant name, resulting in incorrect full variant name.

In my personal NUR repository, I just remove this appending completely and just use the full variant name (`"sgr-iosevka-term"`): https://github.com/suhr/nur-packages/blob/master/pkgs/iosevka/term.nix. And it works pretty well.
