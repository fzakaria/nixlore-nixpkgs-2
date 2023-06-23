From: "jberggg" <jberggg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Miniflux: PostgreSQL server is forced to be local
Date: Fri, 23 Jun 2023 18:57:52 +0000
Message-ID: <108386.c1604728127@nixpkgs.nixlore.dev>
In-Reply-To: <108386@nixpkgs.nixlore.dev>
References: <108386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108386#issuecomment-1604728127
X-GitHub-Login: jberggg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Run into the same issue and was puzzled when I realized that this service spawns a postgresql db.

Especially because it is such a simple service it is very likely that there is something else running on the same host connecting to a local postgres db. The setup of a database should not be the concern of a service. If this convenience makes sense because the service is likely to be used standalone e.g. it is a very resource intensive app, there should be at least a possibility to opt-out.
