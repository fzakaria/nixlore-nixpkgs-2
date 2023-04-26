From: "apfelkuchen6" <apfelkuchen6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] texlive: fix texlive fonts for xetex
Date: Wed, 26 Apr 2023 13:07:33 +0000
Message-ID: <228196.c1523392507@nixpkgs.nixlore.dev>
In-Reply-To: <228196@nixpkgs.nixlore.dev>
References: <228196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228196#issuecomment-1523392507
X-GitHub-Login: apfelkuchen6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After digging a bit more into it, I think that it should probably also work for darwin. 

TeXLive's binary distribution builds XeTeX with the font manager provided by Mac OS's native font framework (from `ApplicationServices`), but since we don't provide this as a build input, it [should fall back to using fontconfig](https://github.com/texlive/texlive-source/blob/master/texk/web2c/configure.ac#L137) [in nixpkgs].  

It would be great if someone with access to a Mac (@xworld21?) could confirm.
