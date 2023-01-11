From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zram-generator: init at 1.1.2
Date: Wed, 11 Jan 2023 12:26:42 +0000
Message-ID: <210190.c1378675054@nixpkgs.nixlore.dev>
In-Reply-To: <210190@nixpkgs.nixlore.dev>
References: <210190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210190#issuecomment-1378675054
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To test:
```
systemd.packages = [ pkgs.zram-generator ];
# a temporary workaround for the issue mentioned above
systemd.services."systemd-zram-setup@".path = [ pkgs.util-linux ];
environment.etc."systemd/zram-generator.conf".text = ''
  [zram0]
  zram-size = ram / 2
'';
```
