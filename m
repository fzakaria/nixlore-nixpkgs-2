From: "Thra11" <Thra11@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Osmscout server
Date: Mon, 22 Feb 2021 13:20:39 +0000
Message-ID: <108354.rc580243416@nixpkgs.nixlore.dev>
In-Reply-To: <108354.rc579898449@nixpkgs.nixlore.dev>
References: <108354@nixpkgs.nixlore.dev> <108354.rc579898449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108354#discussion_r580243416
X-GitHub-Login: Thra11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/valhalla/default.nix b/pkgs/development/libraries/valhalla/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +  postUnpack = ''
> +    cp -vr ${osmbinary}/* source/third_party/OSM-binary/
> +    cp -vr ${date}/* source/third_party/date/
> +    chmod -R +w source/third_party
> +  '';
> +
> +  patches = [
> +    # Can't use fetchpatch as upstream commit also updates changelog, causing conflict:

I never knew you could do that. Probably because it isn't mentioned in the fetchpatch documentation :unamused:.
