From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: Do not remove headers while proxying
Date: Sun, 18 Oct 2020 00:18:47 +0000
Message-ID: <100708.c711097256@nixpkgs.nixlore.dev>
In-Reply-To: <100708@nixpkgs.nixlore.dev>
References: <100708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100708#issuecomment-711097256
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed, a client could tell the server that it accepts a certain encoding, but what would never reach the upstream. Why would an upstream application then use compression?

I'm not an nginx expert, but couldn't nginx handle the `Accept-Encoding` header itself and that is why we decide not to pass it to the upstream?
