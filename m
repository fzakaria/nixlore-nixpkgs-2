From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfsUnstable: 2.1.13 -> 2.2.0-rc4
Date: Sun, 17 Sep 2023 04:15:27 +0000
Message-ID: <246163.c1722387177@nixpkgs.nixlore.dev>
In-Reply-To: <246163@nixpkgs.nixlore.dev>
References: <246163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246163#issuecomment-1722387177
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found the issue:

In extra-utils for the initrd we do: `stripDirs "$STRIP" "$RANLIB" "lib bin" "-s"`
This is causing that the `sa_protocol_names` gets dropped from the shared object.
