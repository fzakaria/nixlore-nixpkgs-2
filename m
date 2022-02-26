From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] desktopToDarwinBundle: fix squircle icons
Date: Sat, 26 Feb 2022 22:46:58 +0000
Message-ID: <161003.c1052736186@nixpkgs.nixlore.dev>
In-Reply-To: <161003@nixpkgs.nixlore.dev>
References: <161003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161003#issuecomment-1052736186
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, it depends on all the apps that have registered UTI. The first in the list is often one defined by Apple probably. We don't have to go with the entire list, that's just to make inspecting things easier. I don't think we'll be able to  find a more official conversion from MIME to UTI than the one by Apple. The impurity doesn't seem like a deal breaker to me, we could just prevent these app derivations from being cached so plists generated on older systems with a less complete UTI database don't get used on newer systems. And if it's really important, we could pre-generate the entire mapping based on whatever's the current list of official MIME types from IANA and maybe some common extra ones like video/x-matroska.
