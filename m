From: "hqurve" <hqurve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `emacsPackages.map` fails due to hash mismatch
Date: Thu, 24 Feb 2022 00:37:36 +0000
Message-ID: <161544.c1049365783@nixpkgs.nixlore.dev>
In-Reply-To: <161544@nixpkgs.nixlore.dev>
References: <161544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/161544#issuecomment-1049365783
X-GitHub-Login: hqurve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@drmrcol In the future, it might be more helpful if you post what you believe may have caused the issue or instead share the part of your config which when included causes the issue. Like disable parts of your config and rebuild until the issue appears/disappears since sharing the output path alone makes it hard to find the issue

I got lucky by grepping the hash and it showed up [here](https://github.com/NixOS/nixpkgs/blob/nixos-21.11/pkgs/applications/editors/emacs/elisp-packages/elpa-generated.nix#L2332) and can be accessed by `emacsPackages.map`. Apparently the hash changed since on a recent commit to master  the only change was to the hash (https://github.com/NixOS/nixpkgs/commit/1dc68f203cc0d495dcd271d973590511adb1aaa6). It currently builds on master but not on nixos21.11

Here might be a possibly related issue where emacs packages hashes change. https://github.com/NixOS/nixpkgs/issues/75714  (I dont know if this is something we need to live with)
