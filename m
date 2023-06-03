From: "virchau13" <virchau13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Segmentation fault running Android emulator provided by androidenv.composeAndroidPackages
Date: Sat, 03 Jun 2023 14:01:54 +0000
Message-ID: <219745.c1574969257@nixpkgs.nixlore.dev>
In-Reply-To: <219745@nixpkgs.nixlore.dev>
References: <219745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/219745#issuecomment-1574969257
X-GitHub-Login: virchau13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I managed to get it working without changing GPU settings by adding `vulkan-loader` and `libGL` to a FHS environment (although I'm not sure if a FHS environment is required).

Note that `-gpu guest` / `-gpu swiftshader_indirect` are both software rendering and probably a lot more inefficient. I believe the issue is simply that the emulator tries to get `-gpu host` GPU hardware acceleration working, but can't find Vulkan and OpenGL.
