From: "justin-sleep" <justin-sleep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: build in Cherryview pinctrl driver
Date: Mon, 01 Nov 2021 19:55:43 +0000
Message-ID: <143252.c956541536@nixpkgs.nixlore.dev>
In-Reply-To: <143252@nixpkgs.nixlore.dev>
References: <143252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143252#issuecomment-956541536
X-GitHub-Login: justin-sleep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm that the internal keyboard functions correctly after adding the following to my configuration.nix file:
```nix
{
  boot.kernelPatches = [{
    name = "cherryview-builtin";
    patch = null;
    extraConfig = ''
      PINCTRL_CHERRYVIEW y
    '';
  }];
}
```
