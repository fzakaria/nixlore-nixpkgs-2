From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] onlyoffice-documentserver: init at 7.1.1-23; nixos/onlyoffice: init
Date: Wed, 20 Jul 2022 10:50:35 +0000
Message-ID: <181258.c1190124899@nixpkgs.nixlore.dev>
In-Reply-To: <181258@nixpkgs.nixlore.dev>
References: <181258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181258#issuecomment-1190124899
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm now running your onlyoffice service in an isolated container with its own network and this works great ;)

I have a Caddy web server which does the SSL certificate stuff for me. It has the domain `office.example.org` which is a reverse proxy to the internal `onlyoffice` container (port 80, non-SSL).

Unfortunately the Nginx web server of the Onlyoffice module seems to redirect to `http://` so I'm not able to use it in Nextcloud:

![image](https://user-images.githubusercontent.com/757752/179964640-4d955391-940d-40f2-b206-e3b4a9f2f645.png)

Probably related to this issue https://github.com/ONLYOFFICE/docker-onlyoffice-nextcloud/issues/22
