From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to use HIP/ROCM with Blender on a 5600G
Date: Thu, 10 Nov 2022 14:10:37 +0000
Message-ID: <200467.c1310335646@nixpkgs.nixlore.dev>
In-Reply-To: <200467@nixpkgs.nixlore.dev>
References: <200467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/200467#issuecomment-1310335646
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixos-unstable has the `blender-hip` package. The default blender package has no hip support because hip and its dependencies increase the closure size by a lot.
Looking at the blender code again, the first entry searches just for the library name. So probably one can just set `LD_LIBRARY_PATH` instead of relying on some global directory?
