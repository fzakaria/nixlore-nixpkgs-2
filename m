From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gstreamer 1.18.0: Build documentation?
Date: Fri, 25 Sep 2020 16:35:34 +0000
Message-ID: <98769.c699029901@nixpkgs.nixlore.dev>
In-Reply-To: <98769@nixpkgs.nixlore.dev>
References: <98769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98769#issuecomment-699029901
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`gtk-doc` generates documentation to `share/gtk-doc` which is [moved to `${!outputDevdoc}`](https://github.com/NixOS/nixpkgs/blob/b8883134be4dd088116267556a5152cdbf7ac61f/pkgs/build-support/setup-hooks/multiple-outputs.sh#L142), which [defaults to `REMOVE`](https://github.com/NixOS/nixpkgs/blob/b8883134be4dd088116267556a5152cdbf7ac61f/pkgs/build-support/setup-hooks/multiple-outputs.sh#L41) when `devdoc` output is not present.

We might want to move the HotDoc directories to `${!outputDevdoc}` but it will be impossible if there is no way to distinguish between development documentation and other stuff installed to `share/doc/html`.
