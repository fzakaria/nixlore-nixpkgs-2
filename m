From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsa-udev-rules: new rule for voyager keyboard
Date: Sat, 18 Nov 2023 20:02:27 +0000
Message-ID: <258292.rc1398264620@nixpkgs.nixlore.dev>
In-Reply-To: <258292.patch.9d5d8af186d1@nixpkgs.nixlore.dev>
References: <258292@nixpkgs.nixlore.dev> <258292.patch.9d5d8af186d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258292#discussion_r1398264620
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/zsa-udev-rules/default.nix b/pkgs/os-specific/linux/zsa-udev-rules/default.nix
> @@ -20,6 +20,8 @@ stdenv.mkDerivation rec {
>      mkdir -p $out/lib/udev/rules.d
>      cp dist/linux64/50-oryx.rules $out/lib/udev/rules.d/
>      cp dist/linux64/50-wally.rules $out/lib/udev/rules.d/
> +    echo '# Voyager' >> $out/lib/udev/rules.d/50-wally.rules

as the voyager is not flashable via wally, i would suggest to drop a 50-keymapp.rules in there or so, or alternative, key may ask upstream to add that in their repo, then we just need to bump the version (so like amroisie suggested, and i would also prefer that)
