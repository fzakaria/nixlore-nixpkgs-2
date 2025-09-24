From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Setting locale to "eo" causes NixOS to fail to build, citing "unknown keysym 'left_double_quotation_mark'"
Date: Wed, 24 Sep 2025 23:42:58 +0000
Message-ID: <179607.c3331036198@nixpkgs.nixlore.dev>
In-Reply-To: <179607@nixpkgs.nixlore.dev>
References: <179607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179607#issuecomment-3331036198
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since this issue doesn't mention this, the following config is sufficient to reproduce the error:

```nix
  i18n.defaultLocale = "eo";
  console.useXkbConfig = true;
  services.xserver.xkb = {
    layout = "us";
    variant = "colemak";
  };
```
