From: "queezle42" <queezle42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/greetd: Add greetd module
Date: Fri, 02 Apr 2021 18:43:23 +0000
Message-ID: <118294.c812660676@nixpkgs.nixlore.dev>
In-Reply-To: <118294@nixpkgs.nixlore.dev>
References: <118294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118294#issuecomment-812660676
X-GitHub-Login: queezle42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While that works great for the common use case, the suggested change breaks with "kiosk"-style usage by changing a normal user to a system user. The simplest example that breaks (I actually use this to experiment with my pinephone):
```nix
services.greetd = {
  enable = true;
  settings = {
    default_session = {
      command = "sway";
      user = "queezle";
    };
  };
};
```

An alternative would be to create the `greeter`-user by default and set
`services.greetd.settings.default_session.usert = mkDefault "greeter";`

You could then remove the `user = "greeter";` line from your configuration; the disadvantage is that this reserves the `greeter`-username NixOS-wide.
