From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.dask-gateway: init at 0.8.0
Date: Wed, 05 Aug 2020 15:00:18 +0000
Message-ID: <94693.c669244267@nixpkgs.nixlore.dev>
In-Reply-To: <94693@nixpkgs.nixlore.dev>
References: <94693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94693#issuecomment-669244267
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jonringer needs to be a python package due to how it is used. Often times the `dask-gateway-server` is subclassed to add additional features to the server. I wish that they hadn't decided to build a go proxy server that is self contained in the package (the proxy server will not be extended). Especially since there are existing tools that fit their use case e.g. traefik. 

@FRidh both of these packages come from the same git repo https://github.com/dask/dask-gateway. So me saying that they need to be updated together is because they are released together. Should I switch to using the git repo and build from that? Should I set `dask-gateway.src = dask-gateway-server.src; dask-gateway.version = dask-gateway-server.version;` for example. I'm thinking this would be more robust.
