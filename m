From: "pietdevries94" <pietdevries94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bug: Remmina fails to connect RDP over TLS
Date: Wed, 14 Dec 2022 08:03:59 +0000
Message-ID: <203976.c1350590022@nixpkgs.nixlore.dev>
In-Reply-To: <203976@nixpkgs.nixlore.dev>
References: <203976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/203976#issuecomment-1350590022
X-GitHub-Login: pietdevries94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@houstdav000 Thanks for the tip. For the people like me, who need this to work for their job or anything, here is the workaround: 
```
environment.systemPackages = with pkgs; [
  (remmina.override { freerdp = (freerdp.override { openssl = pkgs.openssl_1_1; }); })
];
```
