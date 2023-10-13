From: "999eagle" <999eagle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] viber: 16.1.0.37 -> 21.0.0.1
Date: Fri, 13 Oct 2023 19:45:28 +0000
Message-ID: <260580.c1762117794@nixpkgs.nixlore.dev>
In-Reply-To: <260580@nixpkgs.nixlore.dev>
References: <260580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260580#issuecomment-1762117794
X-GitHub-Login: 999eagle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One easy way to get Viber at least running in NixOS would be to use the AppImage provided by upstream instead of the Debian package. I'm not sure whether all features work this way though.

Full derivation would only look something like this:
<pre>
appimageTools.wrapType2 {
  pname = "viber";
  version = "20.3.0.1";
  src = fetchurl {
    # Official link: https://download.cdn.viber.com/desktop/Linux/viber.AppImage
    url = "https://web.archive.org/web/20230906015341/https://download.cdn.viber.com/desktop/Linux/viber.AppImage";
    hash = "sha256-pe9ysfitIWdFJQGWgkbgNuL1RhQSBv58RrYGbnj8z+4=";
  };
  meta = {...};
}
</pre>
