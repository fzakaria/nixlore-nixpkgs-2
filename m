From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ffmpeg 5.1.2
Date: Tue, 28 Mar 2023 14:16:04 +0000
Message-ID: <223454.c1486980382@nixpkgs.nixlore.dev>
In-Reply-To: <223454@nixpkgs.nixlore.dev>
References: <223454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/223454#issuecomment-1486980382
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

packageOverrides, huh? I've never used that because overlays are generally the preferred method of overlaying changes to the package set. Please try using overlays. I have a hunch that it's due to the `.override` shennanigans we do for ffmpeg in all-packages and that packageOverrides doesn't like that.

Alternatively, this would be a great opportunity to test [https://github.com/NixOS/nixpkgs/pull/213378](https://github.com/NixOS/nixpkgs/pull/213378)'s improved `programs.steam.package` option like this:

```Nix
  programs.steam.enable = true;
  programs.steam.package = pkgs.steam.override {
    extraPkgs = pkgs: [ pkgs.icu ];
  };
```

;)

(PS: icu is in Steam's fhsenv by default. Only `steam-small` doesn't have it.)
