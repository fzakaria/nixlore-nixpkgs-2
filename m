From: "roblabla" <roblabla@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yara: 4.0.1 -> 4.0.5
Date: Sat, 27 Feb 2021 15:40:50 +0000
Message-ID: <114562.c787091685@nixpkgs.nixlore.dev>
In-Reply-To: <114562@nixpkgs.nixlore.dev>
References: <114562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114562#issuecomment-787091685
X-GitHub-Login: roblabla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oof, sorry about that, haven't used nixos in a while :sweat_smile: 

So I managed to update it properly, but hit a small bug. It appears that the build breaks when static libraries are disabled (which nixos does automatically). This got fixed in master, but the latest release, 4.0.5, still has the problem. See https://github.com/VirusTotal/yara/commit/52e6866023b9aca26571c78fb8759bc3a51ba6dc. So I added the `dontDisableStatic = false;` attribute with a comment explaining what's up.
