From: "Thra11" <Thra11@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Osmscout server
Date: Tue, 23 Feb 2021 18:21:41 +0000
Message-ID: <108354.c784411638@nixpkgs.nixlore.dev>
In-Reply-To: <108354@nixpkgs.nixlore.dev>
References: <108354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108354#issuecomment-784411638
X-GitHub-Login: Thra11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right. Now we once again have something that builds _and_ runs.

Not entirely happy with the workaround for the HowardHinnant/date dependency, but valhalla puts us in a slightly awkward position there: Valhalla bundles date as a vendored build-time dependency, doesn't install the date headers which it uses, but then expects users to have the exact same version installed when building against valhalla (I assume they expect you to use valhalla as vendored dependency or something?). The alternative solution is to de-vendor date as a separate package, but since it probably still needs to be pinned to the version valhalla wants, that could actually end up being worse.
