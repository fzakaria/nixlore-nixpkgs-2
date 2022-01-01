From: "hqurve" <hqurve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firejail.wrappedBinaries has no effect
Date: Sat, 01 Jan 2022 00:32:11 +0000
Message-ID: <152852.c1003474106@nixpkgs.nixlore.dev>
In-Reply-To: <152852@nixpkgs.nixlore.dev>
References: <152852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/152852#issuecomment-1003474106
X-GitHub-Login: hqurve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes... I am unsure what the order is in general (when priorities are the same), but if you have two derivations with the same file name, only one persists when linked. So, in this case it seems that the executable thunderbird took priority while linking the systempath and your firejail version got overwritten.

Also, the systemPackages option ignores collisions :p https://github.com/NixOS/nixpkgs/blob/5b091d4fbe3b7b7493c3b46fe0842e4b30ea24b3/nixos/modules/config/system-path.nix#L172

See: https://github.com/NixOS/nixpkgs/blob/5b091d4fbe3b7b7493c3b46fe0842e4b30ea24b3/pkgs/build-support/buildenv/default.nix


I suspect the reason why you have thunderbird also in systemPackages is that you want the desktop file and so on. What you could do is replace `thunderbird` with `(pkgs.lowPrio thunderbird)` in systemPackages. Also, dont do this for any package without first checking that some aspects, such as the executable in the deskop file, do not directly link to the original derivation (eg zoom's desktop file directly links to the original derivation).
