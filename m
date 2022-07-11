From: "ken-matsui" <ken-matsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] poac: init at 0.4.1
Date: Mon, 11 Jul 2022 14:05:39 +0000
Message-ID: <178258.c1180452036@nixpkgs.nixlore.dev>
In-Reply-To: <178258@nixpkgs.nixlore.dev>
References: <178258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178258#issuecomment-1180452036
X-GitHub-Login: ken-matsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@AndersonTorres 

[CPM](https://github.com/cpm-cmake/CPM.cmake) is also downloaded through a network but can be cached.
However, when specifying a cache directory, the CPM.cmake should be under `cpm` directory:
https://github.com/cpm-cmake/CPM.cmake/blob/5961f9f9fb6d5d8fa387e26b2dd1b40fa1d77a5c/cmake/get_cpm.cmake#L6

Therefore, I have to rename the directory and the filename of `CPM.cmake`.

1. Clone https://github.com/cpm-cmake/CPM.cmake.git
2. Rename `CPM.cmake/cmake` to `CPM.cmake/cpm`
3. Rename the filename of `CPM.cmake/cpm/CPM.cmake` to [`CPM_0.35.1.cmake`](https://github.com/poacpm/poac/blob/9e9b7018d58237ae7bf8bf5cd8e8891985298217/cmake/CPM.cmake#L2)
4. Add `-DCPM_SOURCE_CACHE=${cpm}` to the cmake flags

or

1. Create a `tmp/cpm` directory
2. Download https://github.com/cpm-cmake/CPM.cmake/releases/download/v0.35.1/CPM.cmake and put it into the directory created on 1
3. Rename the filename of `tmp/cpm/CPM.cmake` to [`CPM_0.35.1.cmake`](https://github.com/poacpm/poac/blob/9e9b7018d58237ae7bf8bf5cd8e8891985298217/cmake/CPM.cmake#L2)
4. Add `-DCPM_SOURCE_CACHE=tmp` to the cmake flags

Is it possible to describe the above process in a nix file?
