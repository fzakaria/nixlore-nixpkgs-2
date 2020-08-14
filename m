From: "ymarkus" <ymarkus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] odafileconverter: init at 21.7.0.0
Date: Fri, 14 Aug 2020 08:23:11 +0000
Message-ID: <95392.rc470481632@nixpkgs.nixlore.dev>
In-Reply-To: <95392.r467393387@nixpkgs.nixlore.dev>
References: <95392@nixpkgs.nixlore.dev> <95392.r467393387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95392#discussion_r470481632
X-GitHub-Login: ymarkus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/odaconverter/default.nix b/pkgs/applications/graphics/odaconverter/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +
> +    find $out/libexec -type f | while read file; do
> +      echo "patching $file"
> +      patchelf --set-rpath '${rpath}' $file
> +    done
> +  '';
> +
> +  meta = with stdenv.lib; {

Please add a maintainer as per [the nixpkgs manual](https://nixos.org/nixpkgs/manual/#reviewing-contributions-new-packages):
> A maintainer must be set. This can be the package submitter or a community member that accepts to take maintainership of the package.

If you aren't yet a maintainer, you would have to add yourself to `maintainers/maintainer-list.nix`

As an example, this is how I do it: 
```
meta = with stdenv.lib; {
  [...]
  maintainers = with maintainers; [ ymarkus ];
}
```
