From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: fix APNG support
Date: Sat, 19 Jun 2021 11:25:29 +0000
Message-ID: <127426.c864393357@nixpkgs.nixlore.dev>
In-Reply-To: <127426@nixpkgs.nixlore.dev>
References: <127426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127426#issuecomment-864393357
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat this might be potentially interesting for you as well as the `libpng` maintainer. Fedora doesn't seem to support APNG, Arch dropped the APNG support almost a year ago (https://github.com/archlinux/svntogit-packages/commit/d4972c77c4b9b5555d229b49de3db87738818543) but e.g. Alpine Linux still has it enabled (https://git.alpinelinux.org/aports/tree/main/libpng/APKBUILD). I haven't looked at other distributions: https://repology.org/project/libpng/versions

Not sure if it's a good idea to drop APNG support or not though.

However, something that we might want to change is the `libpng_apng` attribute (which is equal to `libpng` as `apngSupport` defaults to `true`):
https://github.com/NixOS/nixpkgs/blob/ef6fa37bae180d8361ecd46d59d7a78da9d3359d/pkgs/top-level/all-packages.nix#L16740-L16741
