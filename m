From: "majestrate" <majestrate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lokinet: init at 0.9.9
Date: Tue, 31 May 2022 20:50:41 +0000
Message-ID: <175335.rc886119710@nixpkgs.nixlore.dev>
In-Reply-To: <175335.rc885719028@nixpkgs.nixlore.dev>
References: <175335@nixpkgs.nixlore.dev> <175335.rc885719028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175335#discussion_r886119710
X-GitHub-Login: majestrate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/lokinet.nix b/nixos/modules/services/networking/lokinet.nix
> @@ -0,0 +1,144 @@
> [...]
> +                default = "127.3.2.1";
> +                example = "127.3.2.1";
> +                description = "Address to bind to for handling DNS requests.";
> +              };
> +
> +              upstream = mkOption {
> +                type = listOf str;
> +                default = [ "1.1.1.1" ];

> Thats still not that nice. Software phoning DNS servers itself instead of relying what is configured on the system is annoying. Why can't we use what is written into /etc/resolve.conf?

because parsing /etc/resolv.conf (NOT /etc/resolve.conf) is abysmal, patches welcome, it is on our todo list, so much other shit is on this list that got bumped up higher priority (like the macos port that i dont want to exist).

here is your entry point for the `/etc/resolv.conf` rabbit hole, this is why we haven't done it yet. 
https://man7.org/linux/man-pages/man5/resolv.conf.5.html
