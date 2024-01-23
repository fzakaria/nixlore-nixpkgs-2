From: "muneebusmani" <muneebusmani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cloudflare-warp isn't working
Date: Tue, 23 Jan 2024 15:23:22 +0000
Message-ID: <213177.c1906280048@nixpkgs.nixlore.dev>
In-Reply-To: <213177@nixpkgs.nixlore.dev>
References: <213177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/213177#issuecomment-1906280048
X-GitHub-Login: muneebusmani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ewwhash i think you should mark this as closed as the solution is here:


> In your `configuration.nix`,
> 
> ```
>   environment.systemPackages = [ pkgs.cloudflare-warp ]; # for warp-svc
>   systemd.packages = [ pkgs.cloudflare-warp ]; # for warp-cli
>   systemd.targets.multi-user.wants = [ "warp-svc.service" ]; # causes warp-svc to be started automatically
> ```
> 
> Then all you will need to do is `warp-cli connect` as an ordinary user.
