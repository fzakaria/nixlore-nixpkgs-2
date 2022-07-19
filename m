From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] onlyoffice-documentserver: init at 7.1.1-23; nixos/onlyoffice: init
Date: Tue, 19 Jul 2022 15:28:17 +0000
Message-ID: <181258.c1189197897@nixpkgs.nixlore.dev>
In-Reply-To: <181258@nixpkgs.nixlore.dev>
References: <181258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181258#issuecomment-1189197897
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Edit: Okay probably this is not necessary because I can change the listening port for Nginx directly via
> 
> ```
> nginx.virtualHosts."office.example.org".listen = [{
>   addr = "0.0.0.0";
>   port = 8080;
> }];
> ```

Oh this is though ... Nginx will now run Onlyoffice on http://office.example.org:8080. Now I'm using Caddy as a reverse proxy for the domain https://office.example.org. Unfortunately Nginx will always redirect to http and port 8080. Not sure how to fix this :(
