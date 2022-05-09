From: "yuuyins" <yuuyins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] osrmt: init at 1.8, 1.8 -> unstable-04-24
Date: Mon, 09 May 2022 18:10:32 +0000
Message-ID: <163400.c1121418278@nixpkgs.nixlore.dev>
In-Reply-To: <163400@nixpkgs.nixlore.dev>
References: <163400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163400#issuecomment-1121418278
X-GitHub-Login: yuuyins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it tries to write to current working directory, `/nix/store/<hash-name>/opt`, for example opt/system.log and opt/system_details.log https://github.com/osrmt/osrmt/blob/b4909cd81e53244c15fe4e1a9218a91e37f2965a/src/main/com/osframework/framework/logging/DebugConfig.java#L33-L34.

 but it is worse than that, because basically functionality like creating a new project in the app doesn't work because of trying to write to working directory as well https://github.com/osrmt/osrmt/search?q=new+File
