From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: DNS does not work with Raspberri Pi as k3s agent
Date: Thu, 02 Jun 2022 17:28:03 +0000
Message-ID: <175513.c1145118409@nixpkgs.nixlore.dev>
In-Reply-To: <175513@nixpkgs.nixlore.dev>
References: <175513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175513#issuecomment-1145118409
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

![image](https://user-images.githubusercontent.com/5861043/171688485-d8e97e0b-7625-40e8-afac-156f115b971e.png)
Works for me using RPi4.

```
  boot.kernelModules = [ "overlay" "br_netfilter" ]; # Needed for K3s?
  boot.kernel.sysctl = {
    "net.bridge-nf-call-ip6tables" = 1;
    "net.bridge-nf-call-iptables" = 1;
    "net.ipv4.ip_forward" = 1;
  };
``` 
Have you added this?

My k3s config (lots of junk): https://termbin.com/2kea
