From: "chuahou" <chuahou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord: 0.0.14 -> 0.0.14
Date: Tue, 25 May 2021 10:30:47 +0000
Message-ID: <124185.c847753081@nixpkgs.nixlore.dev>
In-Reply-To: <124185@nixpkgs.nixlore.dev>
References: <124185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124185#issuecomment-847753081
X-GitHub-Login: chuahou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the meantime overriding `discord` with the tarball it wants you to get is sufficient (from [this reddit comment](https://www.reddit.com/r/NixOS/comments/i5bpjy/discord_is_forcing_me_to_update_and_it_gave_me_a/g0ob1ou/)). The relevant code snippet is reproduced below.

    nixpkgs.overlays = [
        (self: super: { discord = super.discord.overrideAttrs (_: { src = builtins.fetchTarball <link-to-tarball>; })
    ];
