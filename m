From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nginx no index for virtualhost
Date: Sat, 05 Mar 2022 11:11:43 +0000
Message-ID: <162840.c1059744475@nixpkgs.nixlore.dev>
In-Reply-To: <162840@nixpkgs.nixlore.dev>
References: <162840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/162840#issuecomment-1059744475
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Correct variant:
```
...
        server {
                listen 0.0.0.0:80 ;
                listen [::0]:80 ;
                server_name default ;
                root /nix/store/rjrbyzasdhjvv038dg3hc27j3jdc7z5v-src;
                extraConfig = ''
                  index index.php;
                  location / {
                        ...
                  }
                '';
        }
...
```
