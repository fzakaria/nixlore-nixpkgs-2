From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsa-udev-rules: new rule for voyager keyboard
Date: Sat, 18 Nov 2023 21:36:45 +0000
Message-ID: <258292.rc1398274946@nixpkgs.nixlore.dev>
In-Reply-To: <258292.rc1398264620@nixpkgs.nixlore.dev>
References: <258292@nixpkgs.nixlore.dev> <258292.rc1398264620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258292#discussion_r1398274946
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

> > drop a 50-keymapp.rules in there or so
> 
> @Shawn8901 I'd love to incorporate your suggestion since you seem to know much more about this than I do (I just copied the rule from ZSA's wiki). However, I don't know how. I've opened an identical [PR](https://github.com/zsa/wally/pull/135) in ZSA's repo and if you wish to `add a suggestion` I'll gladly accept it.

I honestly don't know to much about that,  from overall design upstream has the onyx file, which makes online training via chrome working and the wally file, that makes flashing via wally working. So it feels natural to me, to create a keymapp file for those that is specific for keymapp. 
For my voyager at the moment I have just dropped the rules in udev.extraRules as I did not yet have.preference how to upstream (neither to nixpkgs or wally repo)
