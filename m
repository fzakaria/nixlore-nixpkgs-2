From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rstudio-server: Initial commit for rstudio-server and associated wrapper
Date: Wed, 12 Jan 2022 02:25:10 +0000
Message-ID: <95831.c1010566847@nixpkgs.nixlore.dev>
In-Reply-To: <95831@nixpkgs.nixlore.dev>
References: <95831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95831#issuecomment-1010566847
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The example value for `services.rstudio-server.package` (currently `pkgs.rstudioServerWrapper.override { packages = [ pkgs.rPackages.ggplot2 ]; }`) does not build due to a dangling symlink issue with the wrapper:

```
error: not a directory: `/nix/store/svhiws2l6jn7ygl4zx0yjg10i7i9yr43-RStudio-1.4.1717-wrapper/share'
```

However, I don't have time to look into it this week.
