From: "fedeinthemix" <fedeinthemix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Build arbitrary Julia package environments in Nixpkgs
Date: Tue, 27 Jun 2023 16:48:55 +0000
Message-ID: <225513.c1609886959@nixpkgs.nixlore.dev>
In-Reply-To: <225513@nixpkgs.nixlore.dev>
References: <225513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225513#issuecomment-1609886959
X-GitHub-Login: fedeinthemix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'd be curious if this improves the situation for you @fedeinthemix.

@thomasjm unfortunately, it still fails as before

![image](https://github.com/NixOS/nixpkgs/assets/7670450/9726e433-6588-4738-bdda-8edb556d3e1d)

I believe that the [JLLWrappers.jl](https://github.com/JuliaPackaging/JLLWrappers.jl) sets the path to the libraries when they are loaded, see https://docs.binarybuilder.org/stable/jll/

@drsk0 note that it's not just a problem specific to `gksqt`. It's a problem with all packages making use of binary JLLs.

I wanted to show another example using `Images`, but it fails to build

![image](https://github.com/NixOS/nixpkgs/assets/7670450/7a20a754-0021-4f54-9903-d9a0edc598c5)
