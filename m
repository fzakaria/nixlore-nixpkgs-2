From: "sevenautumns" <sevenautumns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Xow: libusb buggy
Date: Thu, 26 Aug 2021 11:25:35 +0000
Message-ID: <135678.c906320848@nixpkgs.nixlore.dev>
In-Reply-To: <135678@nixpkgs.nixlore.dev>
References: <135678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/135678#issuecomment-906320848
X-GitHub-Login: sevenautumns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see, then I'll have to use my patch until then. 

For others who might run into this problem.  
If you are using flakes you may use my repo as an input  
```nix
{ inputs = { libusb.url = "github:steav005/xow/0fe9cd9"; };
```

And override the used `libusb` (but only for xow)
```nix
{
  nixpkgs.config.packageOverrides = pkgs: {
    xow = pkgs.xow.overrideAttrs (orig: {
      version = "pre-1.0.25";
      buildInputs = [ inputs.libusb.packages.x86_64-linux.libusb ];
    });
  };
}
```

This way only the used libusb is touched
