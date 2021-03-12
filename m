From: "fogti" <fogti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mat2: init at 0.12.0
Date: Fri, 12 Mar 2021 00:27:29 +0000
Message-ID: <116005.c797147191@nixpkgs.nixlore.dev>
In-Reply-To: <116005@nixpkgs.nixlore.dev>
References: <116005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116005#issuecomment-797147191
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think this currently installs the `dolphin` and `nautilus` extensions. **This isn't strictly needed**, but it would be a good idea to create an additional derivation for the `nautilus` extension, as it requires additional python modules, and is pretty independent from the rest (it only depends on `libmat2`, GTK, GDK, Nautilus). The `dolphin` extension is far easier, as it is just a `.desktop` file. imo this could also be placed in another derivation, which installs just the `.desktop` file, so that the extensions can be added and removed without needing to rebuild the main package.
