From: "chewblacka" <chewblacka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onedrivegui: init at 1.0.3
Date: Wed, 11 Oct 2023 12:48:06 +0000
Message-ID: <259224.c1757611950@nixpkgs.nixlore.dev>
In-Reply-To: <259224@nixpkgs.nixlore.dev>
References: <259224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259224#issuecomment-1757611950
X-GitHub-Login: chewblacka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Instead, copy those to $out/share and then patch up the executable to look in the right spot. I haven’t looked at how the program looks up its resources and the stuff in ui, but it might be possible to just wrap the executable and fiddle with PYTHON_PATH in the wrapper.

Many thanks for the suggestions and help. The python script hard-codes the path it uses to look for asset folders (so I'm pretty sure PYTHON_PATH won't work), but it does prepend the path with `DIR_PATH` which by default it sets to the location of the binary. I've patched this using `sed` to instead point to `$out/share/OneDriveGUI` where I've placed the resource folders. This seems to work. I hope this is an acceptable solution. Many thanks!
