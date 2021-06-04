From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: doc: Explain how to link to options in the manual
Date: Fri, 04 Jun 2021 07:53:59 +0000
Message-ID: <102246.c854457067@nixpkgs.nixlore.dev>
In-Reply-To: <102246@nixpkgs.nixlore.dev>
References: <102246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102246#issuecomment-854457067
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We still need to link to options and I have seen someone suggest the incorrect syntax on Matrix yesterday.

Currently, it is ``[`enable`](#opt-services.xserver.libinput.enable)`` for options with custom label and `<xref linkend="opt-services.xserver.libinput.enable"/>` for automatic label. Using the anchor format is important since otherwise (e.g. using `options.html#hash`) will cause the link not to be checked.

Linking options in submodules also is not trivial (replace `<`, `>` and `*` for `_` in the anchor). Or just copy the anchor from the option link on the options page.

Eventually, I want to use empty links for the automatic anchors (e.g. `[](#opt-services.xserver.libinput.enable)`), which has precedent in [MyST](https://myst-parser.readthedocs.io/en/latest/using/syntax.html#targets-and-cross-referencing) but we are not there yet.
