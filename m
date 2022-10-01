From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vim plugins built with `vimUtils.buildVimPlugin` require a `pname` attribute
Date: Sat, 01 Oct 2022 13:58:10 +0000
Message-ID: <193903.c1264372166@nixpkgs.nixlore.dev>
In-Reply-To: <193903@nixpkgs.nixlore.dev>
References: <193903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/193903#issuecomment-1264372166
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

if you change pname by `lib.getName ` as it used to be ? I was afraid lib.getName would take the prefix but if there is a pname that's what it uses:
`getName = attrs: attrs.name or ("${attrs.pname or "«name-missing»"}-${attrs.version or "«version-missing»"}");`
which is kinda weird imho. 
Thing is if you use a different name than the one expected, it can break the `lua require` for neovim (and some vim commands as well potentiall) so I can't think of any reason to set a name != pname. So I would just remove the "name" input  from buildVimPlugin, what do you think ? (with some warning eventually).
