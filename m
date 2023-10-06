From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] cudaPackages: support multiple platforms
Date: Fri, 06 Oct 2023 03:30:22 +0000
Message-ID: <256324.c1749935979@nixpkgs.nixlore.dev>
In-Reply-To: <256324@nixpkgs.nixlore.dev>
References: <256324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256324#issuecomment-1749935979
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ConnorBaker Oh I see you're using a lot of `prev` in the `cudnn` overlay. `prev` should really only be used to access the same attribute that you're overriding in the overlay. Otherwise you end up with those attributes not being properly overridable.

I see you did that to get around infinite recursion errors though. The reason you got those in the first place is because the attribute names of the overlay need to be computable without relying on `final`.

My recommendation is to pass all data that is needed to generate the overlay attribute set names via function arguments outside of the overlay.
