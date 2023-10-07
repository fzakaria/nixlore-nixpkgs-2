From: "bgamari" <bgamari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qgis: Enable mapserver
Date: Sat, 07 Oct 2023 19:04:27 +0000
Message-ID: <259303.c1751796057@nixpkgs.nixlore.dev>
In-Reply-To: <259303@nixpkgs.nixlore.dev>
References: <259303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259303#issuecomment-1751796057
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have looked more closely at the output of the derivation and have concluded that I don't feel comfortable performing an output split. There are simply too many files which I, as a relative casual user of QGIS, cannot easily determine the usage of (e.g. should `share/qgis/svg` belong in the `lib` or `bin` output? the same for `lib/qgis/plugins/libplugin_geometrychecker.so`? `lib/qgis/qgiscrashhandler`?) 

I think either we should merge this as-is or we decide not to merge at all. The risk (and maintainability challenge) of performing an output split strikes me as not justified by the very minor size increase that enabling the server component.

I have, however, integrated @sikmir's suggestion and propagated the change to the LTR derivation.
