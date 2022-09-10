From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] certbot: add certbot.withPlugins
Date: Sat, 10 Sep 2022 15:20:57 +0000
Message-ID: <92786.c1242751768@nixpkgs.nixlore.dev>
In-Reply-To: <92786@nixpkgs.nixlore.dev>
References: <92786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92786#issuecomment-1242751768
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks that worked for me, at least importing the plugin where I have the PR here https://github.com/NixOS/nixpkgs/pull/190677 

Unfortunately it doesn't get recognized yet
```
 environment.systemPackages = with pkgs; [
   ( certbot.withPlugins (ps: with ps; [ python310Packages.certbot-dns-inwx ]) )
 ];
```
```
[root@piproxy:~]# certbot certonly -a dns-inwx -d example.org
Saving debug log to /var/log/letsencrypt/letsencrypt.log
The requested dns-inwx plugin does not appear to be installed
Ask for help or search for solutions at https://community.letsencrypt.org. See the logfile /var/log/letsencrypt/letsencrypt.log or re-run Certbot with -v for more details.
```
