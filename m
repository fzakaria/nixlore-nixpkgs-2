From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-manual: start gradual conversion to markdown
Date: Mon, 14 Dec 2020 14:25:41 +0000
Message-ID: <106847.c744475018@nixpkgs.nixlore.dev>
In-Reply-To: <106847@nixpkgs.nixlore.dev>
References: <106847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106847#issuecomment-744475018
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That is right, NixOS systems depend on NixOS manual by default so we would have to introduce `pandoc` into the NixOS build closure. I would not mind since we compile pandoc statically these days and its closure is pretty small, and for most people, the binary cache is leveraged for the manual anyway, but there was some opposition, particularly from @edolstra.

Also, I do not think it is really possible to achieve the closure size of `libxslt` + `docbook-xsl` if we want to use anything but the barest CommonMark implementation. And https://github.com/NixOS/rfcs/pull/72 mandates extensibility and I am not aware of any extensible Markdown implementations outside of Pandoc, Python/Sphinx and JavaScript ecosystems.

Since https://github.com/NixOS/rfcs/pull/72, was not concrete enough, I am afraid we cannot really do much until the expectations for building NixOS manual are settled.
