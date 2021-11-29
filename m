From: "m-bdf" <m-bdf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rofi: 1.7.0 -> 1.7.1, init rofi-wayland at 1.7.1-wayland1
Date: Mon, 29 Nov 2021 13:18:36 +0000
Message-ID: <147758.c981627027@nixpkgs.nixlore.dev>
In-Reply-To: <147758@nixpkgs.nixlore.dev>
References: <147758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147758#issuecomment-981627027
X-GitHub-Login: m-bdf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @bew, thanks for your review! :heart:

> Since rofi & rofi-wayland are based on 2 different repos, shouldn't the wayland version live entirely in a separate Nix file?

The wayland repo is currently a very up-to-date fork of the main one, that's why it makes sense for me to treat it as a simple patch and add it to the same Nix file. It also avoids code duplication, and thus having to keep two files in sync when e.g. updating a dependency or the `preConfigure` script in one of them.

> Now if we try to update rofi but the repo for rofi-wayland is not up-to-date with rofi, it'll be hard to decouple.

Given the small size of the file, I'm not really sure it would be so hard to decouple :smile: though this is a fair point.

Could we have third point of view maybe?
