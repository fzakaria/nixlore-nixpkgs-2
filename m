From: "jeslinmx" <jeslinmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cloudflare-warp isn't working
Date: Tue, 23 Jan 2024 08:35:49 +0000
Message-ID: <213177.c1905556283@nixpkgs.nixlore.dev>
In-Reply-To: <213177@nixpkgs.nixlore.dev>
References: <213177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/213177#issuecomment-1905556283
X-GitHub-Login: jeslinmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In your `configuration.nix`,

```
  environment.systemPackages = [ pkgs.cloudflare-warp ]; # for warp-svc
  systemd.packages = [ pkgs.cloudflare-warp ]; # for warp-cli
  systemd.targets.multi-user.wants = [ "warp-svc.service" ]; # causes warp-svc to be started automatically
```

Then all you will need to do is `warp-cli connect` as an ordinary user.
