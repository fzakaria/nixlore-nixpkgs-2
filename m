From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wlroots 0.11.0 fails to build
Date: Tue, 11 Aug 2020 20:50:27 +0000
Message-ID: <95205.c672272170@nixpkgs.nixlore.dev>
In-Reply-To: <95205@nixpkgs.nixlore.dev>
References: <95205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95205#issuecomment-672272170
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the report :)
Turns out that part (`postInstall`) isn't even required anymore due to other stdenv changes that happened since then (IIRC the original reason was that copying the library was required to avoid a reference from $examples to $out as that wasn't allowed at the time).

Not sure why the build suddenly broke but the recent Meson update from 0.54.2 to 0.55.0 seems like a likely candidate for such a change.
