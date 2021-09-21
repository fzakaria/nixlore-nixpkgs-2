From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glm: 0.9.8.5 -> 0.9.9.8
Date: Tue, 21 Sep 2021 17:48:15 +0000
Message-ID: <134913.c924218096@nixpkgs.nixlore.dev>
In-Reply-To: <134913@nixpkgs.nixlore.dev>
References: <134913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134913#issuecomment-924218096
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The CMake config files did change, since upstream decided to not support proper installation anymore, and it is using now a custom, simplified config file.

But the patch is wrong now because upstream fixed the CMake target name. Before, `glm` was the target name, now it is `glm::glm` (which is the right format), and `glm` is taken as a library file name, which results in `-lglm` added to the linker flags.

So it is an easy fix, just use the proper target name
