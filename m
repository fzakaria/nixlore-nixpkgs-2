From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: citrix_workspace issues
Date: Fri, 26 Jun 2020 20:36:28 +0000
Message-ID: <89806.c650388680@nixpkgs.nixlore.dev>
In-Reply-To: <89806@nixpkgs.nixlore.dev>
References: <89806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89806#issuecomment-650388680
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does not look like the debug symbols are included. Did you install the packages having `separateDebugInfo` to `environment.systemPackages`? `gdb` relies on `NIX_DEBUG_INFO_DIRS` environment variable which `environment.enableDebugInfo` sets to `/run/current-system/sw/lib/debug` so you need to install the packages to be linked there.
