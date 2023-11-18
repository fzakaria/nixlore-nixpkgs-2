From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsa-udev-rules: new rule for voyager keyboard
Date: Sat, 18 Nov 2023 21:32:54 +0000
Message-ID: <258292.rc1398274592@nixpkgs.nixlore.dev>
In-Reply-To: <258292.rc1398264620@nixpkgs.nixlore.dev>
References: <258292@nixpkgs.nixlore.dev> <258292.rc1398264620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258292#discussion_r1398274592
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

> A quick question: have they confirmed that it is not flashable via Wally? I know that in the documentation they only give rules for the Voyager with Keymapp, but that can be an oversight. Update: I've tested it and I couldn't get it to work.

I have a voyager, and at least wally-cli does not know the USB IDs of the voyager. I guess it might be flashable if someone adds the correct IDs, but I don't want to test if, as I don't know how I might cover if I break it.
I can test tomorrow if wally is able to flash in case I get it running (we just have wally-cli in nixpkgs afaik)
