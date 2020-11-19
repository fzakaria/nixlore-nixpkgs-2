From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services/loki: Loki: Cannot connect to Loki. Unexpected error
Date: Thu, 19 Nov 2020 09:46:37 +0000
Message-ID: <104257.c730254757@nixpkgs.nixlore.dev>
In-Reply-To: <104257@nixpkgs.nixlore.dev>
References: <104257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104257#issuecomment-730254757
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is my configuration:

https://github.com/Mic92/dotfiles/blob/master/nixos/rock/modules/loki.nix

I put it behind nginx with basic auth (ldap with pam in my case but you can also use text file based one). Than I just use promtail on all my other hosts like that: https://github.com/Mic92/dotfiles/blob/master/nixos/modules/promtail.nix

Did you opened up the firewall for caddy? Can you reach caddy with curl? Also your port in loki is 3100 while caddy redirects to port 3000. Use `tcpdump -i any -n port 443 or port 3000` to see if packages are proxied correctly.
