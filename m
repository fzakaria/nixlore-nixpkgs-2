From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Lemmy module with database
Date: Fri, 01 Oct 2021 12:07:37 +0000
Message-ID: <139174.c932171879@nixpkgs.nixlore.dev>
In-Reply-To: <139174@nixpkgs.nixlore.dev>
References: <139174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139174#issuecomment-932171879
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A couple of updates are here https://github.com/happysalada/nixpkgs/commit/fc95a1b6a8eeb30b1b23d35eaa189d75e9b9e4b7

I included most of the fixes suggested, I still have to check the createLocally pattern however.

One thing that I came to realise was that since the `config.hjson` file is supposed to be copied everytime the service starts, I thought it would make more sense to keep it in a `RuntimeDirectory` rather than a `StateDirectory`. That way it can be kept as read only and is destroyed everytime the service is stopped. If it was kept in StateDirectory, the old version needs to be removed everytime the service is started.

@billewanick one problem I found out though is that we forgot to include the static directory of the `lemmy-ui` package. Trying to deploy it works, however there is no css files. https://lemmy.union.rocks/
We have in the `postInstall` phase of the lemmy-ui to copy the `assets` or `static` directory into `$out` so that it's available.
