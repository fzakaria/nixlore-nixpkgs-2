From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] onlyoffice-documentserver: init at 7.1.1-23; nixos/onlyoffice: init
Date: Mon, 18 Jul 2022 14:38:30 +0000
Message-ID: <181258.c1187582736@nixpkgs.nixlore.dev>
In-Reply-To: <181258@nixpkgs.nixlore.dev>
References: <181258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181258#issuecomment-1187582736
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We would need to port (almost) all of nginx location rules over to Caddy. I currently don't have the time to look into this so for now you would need to use nginx.

That makes sense. What do you think about adding an option like `services.onlyoffice.webserver.port` where I could change the default listening port of Nginx to something else (for example 8080)? We only have to set `nginx.virtualHosts.<name>.listen = [ { port = 8080 } ];`

Edit: Okay probably this is not necessary because I can change the listening port for Nginx directly via
```
nginx.virtualHosts."office.example.org".listen = [{
  addr = "0.0.0.0";
  port = 8080;
}];
```
