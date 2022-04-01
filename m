From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pinegrow: bugfix for missing gsettings
Date: Fri, 01 Apr 2022 08:02:00 +0000
Message-ID: <166275.c1085559733@nixpkgs.nixlore.dev>
In-Reply-To: <166275@nixpkgs.nixlore.dev>
References: <166275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166275#issuecomment-1085559733
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Artturin thanks for having a look! Unfortunatly, your changes fail when trying to open a file: `No GSettings schemas are installed on the system`
> 
> This is why I switched from `wrapGApps`.
> 
> Maybe you have another idea?

the setup hook that adds `GSETTINGS_SCHEMAS_PATH` which is used by `wrapGApps` is only set in the *fixup phases

thats why it wasn't adding the `XDG_DATA_DIRS`
