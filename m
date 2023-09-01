From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/immich: init at 1.79.1
Date: Fri, 01 Sep 2023 07:22:14 +0000
Message-ID: <244803.c1702291080@nixpkgs.nixlore.dev>
In-Reply-To: <244803@nixpkgs.nixlore.dev>
References: <244803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244803#issuecomment-1702291080
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With a little nginx config like this

```Nix
    {
      locations = {
        "/" = {
          proxyPass = "http://127.0.0.1:${toString webCfg.port}";
        };
        "${webCfg.apiUrlExternal}/" = {
          proxyPass = "${webCfg.serverUrl}/";
        };
      };
    };
```

and a bit of faffing about with db and search gets us a working Immich on NixOS:

![image](https://github.com/NixOS/nixpkgs/assets/18599032/63cef7d8-2d9e-4c0b-9551-2822a7f08439)
