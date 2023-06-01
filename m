From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgsStatic.openldap: fix static build, mark as broken due failing tests
Date: Thu, 01 Jun 2023 11:20:27 +0000
Message-ID: <235270.c1571863832@nixpkgs.nixlore.dev>
In-Reply-To: <235270@nixpkgs.nixlore.dev>
References: <235270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235270#issuecomment-1571863832
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After my patch, you can set `openldapSupport ? lib.meta.availableOn stdenv.hostPlatform openldap` for every reverse dependency, so static version will not be built with openldap. If I set `doCheck = !static`, reverse dependencies will be succesfully built and linked with openldap that has known issues. You sure it is desired outcome?
