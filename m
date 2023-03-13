From: "kevinboulain" <kevinboulain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: In some cases, enabling networkd will break in-initrd network
Date: Mon, 13 Mar 2023 18:42:01 +0000
Message-ID: <157034.c1466729585@nixpkgs.nixlore.dev>
In-Reply-To: <157034@nixpkgs.nixlore.dev>
References: <157034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/157034#issuecomment-1466729585
X-GitHub-Login: kevinboulain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same here, but the following workaround appears to work and will not enable dhcpcd so I can keep using systemd-networkd (the OP was slightly different, so leaving that here for reference):
```
networking = {                                                                                                                                                                                                                 
  dhcpcd.enable = false;                                                                                                                                                                                                       
  useDHCP = true;                                                                                                                                                                                                  
};  
```
I assume #169116 will make that obsolete since the configuration appears to be shareable between stage 1 and 2.
