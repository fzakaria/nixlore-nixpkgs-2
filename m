From: "apfelkuchen6" <apfelkuchen6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: ConTeXt LMTX
Date: Sat, 25 Mar 2023 20:05:58 +0000
Message-ID: <222851.c1483911154@nixpkgs.nixlore.dev>
In-Reply-To: <222851@nixpkgs.nixlore.dev>
References: <222851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/222851#issuecomment-1483911154
X-GitHub-Login: apfelkuchen6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Edit: let me clarify that the output of texlive.combine is now split in texmf, doc, and the final output. If ConTeXt needs it, we can expose texmf (say as a fake split output).

needing is a strong word, but it would be incredibly easy to consume on the ConTeXt side, so I'd love that. But then `pkgs.context.override { extraModules = [ pkgs.texlive.combined-scheme-full.texmf-dist ]; }`
would probably still build all the formats, only to discard them. So keeping a "take dependency closure and combine"-function separate from the combine-function that also builds the formats and mktexlsrs accessible in the texlive scope might be even better for the ConTeXt side when the "take dependency closure"-behaviour is removed from the .pkgs attributes of the packages in texlive.
