From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {cdrdao,whipper}: support Darwin and add patch
Date: Fri, 04 Aug 2023 10:12:02 +0000
Message-ID: <247063.rc1284242942@nixpkgs.nixlore.dev>
In-Reply-To: <247063.rc1284175920@nixpkgs.nixlore.dev>
References: <247063@nixpkgs.nixlore.dev> <247063.rc1284175920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247063#discussion_r1284242942
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/cd-dvd/cdrdao/default.nix b/pkgs/tools/cd-dvd/cdrdao/default.nix
> @@ -1,21 +1,60 @@
> [...]
> -  nativeBuildInputs = [ pkg-config ];
> -  buildInputs = [ libvorbis libmad libao ];
> +  nativeBuildInputs = [
> +    pkg-config
> +  ];
> +
> +  buildInputs = [
> +    libiconv

I included `libiconv` here because it's defined conditionally to be a no-op on platforms where it's part of `libc`, and this covers non-Darwin platforms where `libiconv` is separate too; mostly BSDs, admittedly, which don't have the greatest support Nixpkgs story in general currently, but as a macOS user I'm sympathetic to their plight and don't want to knowingly leave them broken. Is there a particular reason to move it to the Darwin-only section?
