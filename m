From: "fogti" <fogti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mat2: init at 0.12.0
Date: Fri, 12 Mar 2021 00:08:45 +0000
Message-ID: <116005.c797140208@nixpkgs.nixlore.dev>
In-Reply-To: <116005@nixpkgs.nixlore.dev>
References: <116005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116005#issuecomment-797140208
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In `_get_bwrap_args` (`libmat2/bubblewrap.py`), `/etc/ld.so.cache` is mounted into the bubblewrap call. This should be removed, too, as it is unneeded, because we hardcoded all executables we call to nix store paths, which contains executables which don't use `/etc/ld.so.cache`.
