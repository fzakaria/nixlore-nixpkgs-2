From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafana-mimir: add initial module
Date: Fri, 29 Apr 2022 13:25:17 +0000
Message-ID: <170829.c1113308192@nixpkgs.nixlore.dev>
In-Reply-To: <170829@nixpkgs.nixlore.dev>
References: <170829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170829#issuecomment-1113308192
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is some thoughts regarding what you mentioned.

- I was thinking of running with `DynamicUser` so as not to require a specific user and group to run mimir. Security wise it seems better.
- regarding the tmpfile. Using `StateDirectory` means systemd will create the folder for us. If the user wants to use another dataDir, I think it makes sense to expect the user to create that folder himself.

regarding the microservices it's an interesting idea. I don't think there is any problem with having several systemd services per module. I have to say though, that I don't think I'll have the capacity to implement that. I'm happy to review and test though!

One more improvement that is both for this and the loki module is to add options to the configuration. So that it's discoverable. I have been lazy with both modules, I'm always thinking about waiting until the config is stable. Would be happy to support by testing such an effort as well. (I use these in their most basic form and I'm really not that knowledgeable about both).
