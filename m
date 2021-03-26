From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PAM authentication for nginx not working on NixOS
Date: Fri, 26 Mar 2021 07:39:17 +0000
Message-ID: <117578.c808008136@nixpkgs.nixlore.dev>
In-Reply-To: <117578@nixpkgs.nixlore.dev>
References: <117578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/117578#issuecomment-808008136
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interestingly, if I run nginx from the terminal without systemd, then it works:

```
$ sudo mkdir /run/nginx
$ sudo chown nginx /run/nginx
$ sudo -u nginx /nix/store/yjqmikwbd06b0yqi11yf9zv4p3jhz61h-nginx-1.18.0/bin/nginx -c /nix/store/1r51wckcm33lwznycmfxb1z8m1faf3va-nginx.conf
```

Just replace the nix store paths (those can be checked from the output of `systemctl status nginx`). Also, I needed to set the port to 8000 so I can run it like this.

```
    ...
    virtualHosts.foo = {
      ...
      listen = [
        {
          addr = "127.0.0.1";
          port = 8000;
          ssl = false;
        }
      ];
     ...
    };
    ...
```

So, I suppose it has something to do with systemd then? Any ideas how to debug further?
