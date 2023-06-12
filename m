From: "alexvorobiev" <alexvorobiev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: error: value is null while a Boolean was expected
Date: Mon, 12 Jun 2023 18:13:30 +0000
Message-ID: <234948.c1587836244@nixpkgs.nixlore.dev>
In-Reply-To: <234948@nixpkgs.nixlore.dev>
References: <234948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/234948#issuecomment-1587836244
X-GitHub-Login: alexvorobiev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it fails at the same place as in the first message in this thread - the license check on some configuration file home-manager is trying to create - .Xresources in my case, kitty.conf in the first message. For the reference, here is the relevant code from my configuration:

```nix
  xresources = {
    extraConfig = (builtins.readFile (
        pkgs.fetchFromGitHub {
        owner = "DanManN";
        repo  = "base16-xresources";
        rev   = "52f4f75bbb7d1ec30b14e3bca9dc30483b255de1";
        sha256 = "0qqcnhlca100a77j3m9jki8y2cnkfq1h5y6gcw4160hjyam7f7c6";
      } + "/xresources/base16-solarized-dark-256.Xresources"
    ) + ''
      st.font:     Source Code Pro:pixelsize=17:antialias=true:autohint=true;
      st.termname: xterm-256color
    '');
  };
```
