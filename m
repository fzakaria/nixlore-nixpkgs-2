From: "phulelouch" <phulelouch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Openvpn, can not do a reverse shell from outside to host through openvpn
Date: Wed, 12 Jul 2023 17:26:54 +0000
Message-ID: <256422.c1728609395@nixpkgs.nixlore.dev>
In-Reply-To: <256422@nixpkgs.nixlore.dev>
References: <256422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/256422#issuecomment-1728609395
X-GitHub-Login: phulelouch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

apperancely you need to config nixos networking.firewall.allowedTCPPorts = []; 

or change iptables. Here you can flush it all if you don't wanna think:

sudo iptables -P INPUT ACCEPT
sudo iptables -P FORWARD ACCEPT
sudo iptables -P OUTPUT ACCEPT

systemctl reload firewall
