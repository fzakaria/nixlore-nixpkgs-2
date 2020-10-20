From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add --rev to update-source-version, add a generic unstable updater
Date: Tue, 20 Oct 2020 08:20:09 +0000
Message-ID: <101083.c712681074@nixpkgs.nixlore.dev>
In-Reply-To: <101083@nixpkgs.nixlore.dev>
References: <101083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101083#issuecomment-712681074
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar 

> we might want to implement it using genericUpdater

I considered that, but
* it would require at least a `versionSorter`, a `versionFilter`, maybe a `makeVersion` parameters
* and/or a way to trigger the --rev behavior
   * which is pretty much specific to unstable versions
* unstableUpdater can make shallow clones, potentially using much less resources (edit: nevermind, we probably get a full clone with the later commands anyway)
* unstableUpdater is quite simple on its own
