From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nginxMainline: enable ktls support
Date: Sun, 02 Jan 2022 19:57:39 +0000
Message-ID: <147027.c1003766945@nixpkgs.nixlore.dev>
In-Reply-To: <147027@nixpkgs.nixlore.dev>
References: <147027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147027#issuecomment-1003766945
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/147027/commits/2f66ac01e91d70837377c4356e5c99843b71f105 broke my config (see below). `hasSSL` means that you have SSL enabled, which is precisely what you don't want when using `rejectSSL`.

```nix
{
  services.nginx.virtualHosts.default = {
    default = true;
    rejectSSL = true;
    extraConfig = "return 444;";
  };
}
```
