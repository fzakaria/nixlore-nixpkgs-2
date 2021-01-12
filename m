From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.xserver doesn't support multiple GPU setups
Date: Tue, 12 Jan 2021 19:22:09 +0000
Message-ID: <108018.c758880545@nixpkgs.nixlore.dev>
In-Reply-To: <108018@nixpkgs.nixlore.dev>
References: <108018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108018#issuecomment-758880545
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can use arrays for duplicate keys and keep the "array" values as a pure string. So maybe something like
```nix
settings = [
  {  ServerFlags = {
     Option = [
       { AllowMouseOpenFail = "on";
          DontZap = "on";
       }
     ];
  }}
];
```
although at this point you loss basically any individual control of the sections and can only adjust with overrides that's possible within xorg's own config format.

I'm not sure if this is possible, if Xorg parses the configuration in order than it'll be impossible if a `Device` depends on a `Screen` or if any order is to be enforced, it'll probably be a mess of `mkOrder`, `mkBefore`, and `mkAfter` in which case I would just prefer the existing schematic that's less messy.
