From: "wyndon" <wyndon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tor never finishes bootstrapping in the systemd service
Date: Sun, 17 Apr 2022 05:46:20 +0000
Message-ID: <167463.c1100809446@nixpkgs.nixlore.dev>
In-Reply-To: <167463@nixpkgs.nixlore.dev>
References: <167463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167463#issuecomment-1100809446
X-GitHub-Login: wyndon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I've made some tests.

> alright this is a minimal config that works now @wyndon
> 
> ```
>   services.tor = {
>     enable = true;
>     settings = {
>       # socksListenAddress sets 9050 by default
>       # SOCKSPort = [{ port = 9050; }];
>       ControlPort = [{ port = 9051; }];
>     };
> 
>     client.enable = true;
>   };
> ```

Your solution didn't work for me.

So I took the configuration used by the service, used it manually with `sudo -u tor tor -f torrc`, and removed lines from the config file to see which part was causing the problem.

It turned out that, after removing `DataDirectory /var/lib/tor`, Tor worked as expected. So I simply deleted `/var/lib/tor` and restarted the systemd service, and everything was reworking. :shrug:
