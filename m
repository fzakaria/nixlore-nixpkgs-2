From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsStatic.dbus does not compile with x11Support = true
Date: Thu, 25 Mar 2021 14:56:03 +0000
Message-ID: <103279.c806897909@nixpkgs.nixlore.dev>
In-Reply-To: <103279@nixpkgs.nixlore.dev>
References: <103279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103279#issuecomment-806897909
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep, it's definitely an issue with libX11. I tried building `pkgsStatic.slock` (it just needs a little tweak `makeFlags = [ "CC=${stdenv.targetPlatform.config}-cc" ];`) and I get undefined references to libX11 functions.
