From: "Gaius-lafayette" <Gaius-lafayette@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't reach nixos.org over IPv6
Date: Wed, 24 May 2023 19:55:36 +0000
Message-ID: <233867.c1561846926@nixpkgs.nixlore.dev>
In-Reply-To: <233867@nixpkgs.nixlore.dev>
References: <233867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/233867#issuecomment-1561846926
X-GitHub-Login: Gaius-lafayette
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If anyone else is having this bug and wants a super quick fix, you can add 
```
  networking.extraHosts = ''
   35.231.210.182 nixos.org
   34.148.97.127  nixos.org
  '';
  ```
  to your configuration.nix
  
  when resolving nixos.org, it will prioritize that ipv4 address so you don't need to disable ipv6, as I couldn't. This will probably break really soon but c'est la vie
