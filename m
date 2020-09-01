From: "EmilioPeJu" <EmilioPeJu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] fontdir: Consider scalable fonts in index fonts.dir
Date: Tue, 01 Sep 2020 16:53:24 +0000
Message-ID: <96697.c684996526@nixpkgs.nixlore.dev>
In-Reply-To: <96697@nixpkgs.nixlore.dev>
References: <96697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96697#issuecomment-684996526
X-GitHub-Login: EmilioPeJu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They are ignoring `FontPath` because their goal is to not need a configuration file, which is not a problem for most distributions because they put their fonts in one of the built-ins paths.
My proposal is to create a program configuration parameter e.g: `config.xwayland.defaultFontPath` which would get set if `fontDir` is enabled.
This parameter would be passed to the xwayland derivation as an argument with a default value of empty string.
Do you agree with that approach?
