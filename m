From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fwupd: 1.8.4 -> 1.8.9
Date: Sun, 22 Jan 2023 10:55:32 +0000
Message-ID: <212032.c1399453454@nixpkgs.nixlore.dev>
In-Reply-To: <212032@nixpkgs.nixlore.dev>
References: <212032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212032#issuecomment-1399453454
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now, looking at `lddtree result/bin/.*`, it appears `result/bin/.dbxtool-wrapped` and `result/bin/.fwupdate-wrapped`. And `result/libexec/fwupd/.fwupdoffline-wrapped` and `result/libexec/fwupd/.fwupd-wrapped`.

Now I am starting to wonder if we should not just change the value of `libdir_pkg` to be relative to `prefix`. It’s not like anything within goes to the `lib` output.
