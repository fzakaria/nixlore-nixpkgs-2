From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onedrivegui: init at 1.0.3
Date: Tue, 10 Oct 2023 20:21:24 +0000
Message-ID: <259224.c1756165015@nixpkgs.nixlore.dev>
In-Reply-To: <259224@nixpkgs.nixlore.dev>
References: <259224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259224#issuecomment-1756165015
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We definitely do not want anything under $out/bin that’s not an executable.

Instead, copy those to $out/share and then patch up the executable to look in the right spot. I haven’t looked at how the program looks up its resources and the stuff in ui, but it might be possible to just wrap the executable and fiddle with PYTHON_PATH in the wrapper.
